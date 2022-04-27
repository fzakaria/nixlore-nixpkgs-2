From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Wed, 27 Apr 2022 15:02:39 +0000
Message-ID: <170618.rc859912944@nixpkgs.nixlore.dev>
In-Reply-To: <170618.r955060576@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.r955060576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r859912944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glyphsLib/default.nix b/pkgs/development/python-modules/glyphsLib/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "PT66n1WEO5FNcwov8GaXT1YNrAi22X4HN7iVNkuehKI=";
> +  };
> +
> +  checkInputs = [ pytest ];
> +
> +  nativeBuildInputs = [ setuptools_scm ];

```suggestion
  nativeBuildInputs = [ setuptools-scm ];
```
