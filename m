From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Wed, 27 Apr 2022 14:59:25 +0000
Message-ID: <170618.rc859909248@nixpkgs.nixlore.dev>
In-Reply-To: <170618.patch.3538ce088a6f@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.patch.3538ce088a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r859909248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufoLib2/default.nix b/pkgs/development/python-modules/ufoLib2/default.nix
> @@ -25,6 +26,8 @@ buildPythonPackage rec {
>      fs
>    ];
>  
> +  nativeBuildInputs = [ setuptools_scm ];

```suggestion
  nativeBuildInputs = [ setuptools-scm ];
```
