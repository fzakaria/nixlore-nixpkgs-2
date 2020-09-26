From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyvips: init at 2.1.12
Date: Sat, 26 Sep 2020 19:02:56 +0000
Message-ID: <98866.rc495485602@nixpkgs.nixlore.dev>
In-Reply-To: <98866.patch.9742486e845b@nixpkgs.nixlore.dev>
References: <98866@nixpkgs.nixlore.dev> <98866.patch.9742486e845b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98866#discussion_r495485602
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvips/default.nix b/pkgs/development/python-modules/pyvips/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0pg0dxhxgi2m7bb5bi5wpx9hgnbi8ws1bz6w2dldbhi52pizghl4";
> +  };
> +
> +  buildInputs = [
> +    python3Packages.pytestrunner
> +    python3Packages.pkgconfig
> +  ];

```suggestion
  nativeBuildInputs = [
    pytestrunner
    pkg-config
  ];
```
