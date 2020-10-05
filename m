From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-miio: fix build
Date: Mon, 05 Oct 2020 00:49:56 +0000
Message-ID: <99585.rc499307409@nixpkgs.nixlore.dev>
In-Reply-To: <99585.patch.fbb0517aa3d2@nixpkgs.nixlore.dev>
References: <99585@nixpkgs.nixlore.dev> <99585.patch.fbb0517aa3d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99585#discussion_r499307409
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-miio/default.nix b/pkgs/development/python-modules/python-miio/default.nix
> @@ -11,6 +11,8 @@
>  , pytz
>  , tqdm
>  , netifaces
> +, croniter
> +, importlib-metadata

```suggestion
, importlib-metadata
, lib
```

```
error: while evaluating anonymous function at /home/jon/.cache/nixpkgs-review/pr-99585-1/nixpkgs/lib/meta.nix:46:54, called from undefined position:
while evaluating 'isDerivation' at /home/jon/.cache/nixpkgs-review/pr-99585-1/nixpkgs/lib/attrsets.nix:305:18, called from /home/jon/.cache/nixpkgs-review/pr-99585-1/nixpkgs/lib/meta.nix:46:62:
while evaluating 'callPackageWith' at /home/jon/.cache/nixpkgs-review/pr-99585-1/nixpkgs/lib/customisation.nix:117:35, called from /home/jon/.cache/nixpkgs-review/pr-99585-1/nixpkgs/pkgs/top-level/python-packages.nix:5761:17:
while evaluating 'makeOverridable' at /home/jon/.cache/nixpkgs-review/pr-99585-1/nixpkgs/lib/customisation.nix:67:24, called from /home/jon/.cache/nixpkgs-review/pr-99585-1/nixpkgs/lib/customisation.nix:121:8:
undefined variable 'lib' at /home/jon/.cache/nixpkgs-review/pr-99585-1/nixpkgs/pkgs/development/python-modules/python-miio/default.nix:37:8
```
