From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamlink: 3.2.0 -> 4.1.0; pythonPackages.versioningit: init at 1.1.1
Date: Mon, 02 May 2022 19:31:35 +0000
Message-ID: <171179.rc863124422@nixpkgs.nixlore.dev>
In-Reply-To: <171179.patch.049d2527c414@nixpkgs.nixlore.dev>
References: <171179@nixpkgs.nixlore.dev> <171179.patch.049d2527c414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171179#discussion_r863124422
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    importlib-metadata
> +    packaging
> +    setuptools
> +    tomli
> +  ];
> +
> +  meta = with lib; {
> +    description = "setuptools plugin for determining package version from VCS";

```suggestion
    description = "setuptools plugin for determining package version from VCS";
    homepage = "https://github.com/jwodder/versioningit";
```
