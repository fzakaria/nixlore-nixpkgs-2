From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] plaso: init at 20230311
Date: Wed, 24 Apr 2024 09:21:31 +0000
Message-ID: <232046.rc1577575794@nixpkgs.nixlore.dev>
In-Reply-To: <232046.patch.6cc13785f1ad@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev> <232046.patch.6cc13785f1ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046#discussion_r1577575794
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/artifacts/default.nix b/pkgs/development/python-modules/artifacts/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "20221219";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-rCmmzA9OmUiJPVrOJu2N61zj6Z4MysJP6fOTKRibCm0=";
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml ];

Was changed recently.

```suggestion
  dependencies = [ pyyaml ];
```
