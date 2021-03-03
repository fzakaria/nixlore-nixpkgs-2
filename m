From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] openssh: 8.4p1 -> 8.5p1 and refactor
Date: Wed, 03 Mar 2021 19:53:42 +0000
Message-ID: <115012.rc586733554@nixpkgs.nixlore.dev>
In-Reply-To: <115012.patch.a1aa6bd250e2@nixpkgs.nixlore.dev>
References: <115012@nixpkgs.nixlore.dev> <115012.patch.a1aa6bd250e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115012#discussion_r586733554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -0,0 +1,117 @@
> [...]
> +, extraDesc ? ""
> +, src
> +, extraPatches ? []
> +, extraNativeBuildInputs ? []
> +}:
> +
> +{ lib, stdenv
> +, pkgs

```suggestion
```
