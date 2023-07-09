From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Bulk updates
Date: Sun, 09 Jul 2023 23:49:46 +0000
Message-ID: <242545.rc1257570280@nixpkgs.nixlore.dev>
In-Reply-To: <242545.patch.4a9df4cfc116@nixpkgs.nixlore.dev>
References: <242545@nixpkgs.nixlore.dev> <242545.patch.4a9df4cfc116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242545#discussion_r1257570280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jove/default.nix b/pkgs/applications/editors/jove/default.nix
> @@ -24,25 +25,34 @@ stdenv.mkDerivation (finalAttrs: {
>      ncurses
>    ];
>  
> +  postPatch = ''
> +    patchShebangs testbuild.sh testmailer.sh teachjove jmake.sh
> +    # substituteInPlace paths.h --replace "/bin/sh" "${runtimeShell}"

```suggestion
```
