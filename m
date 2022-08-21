From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootTools: Fix after update of uboot to 2022.07
Date: Sun, 21 Aug 2022 15:29:57 +0000
Message-ID: <187759.rc950863121@nixpkgs.nixlore.dev>
In-Reply-To: <187759.patch.32aa10f0972b@nixpkgs.nixlore.dev>
References: <187759@nixpkgs.nixlore.dev> <187759.patch.32aa10f0972b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187759#discussion_r950863121
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -1,15 +1,18 @@
> [...]
> -, fetchurl
> -, fetchpatch
> -, fetchFromGitHub
>  , bc
>  , bison
>  , dtc
> +, fetchFromGitHub
> +, fetchpatch

I think these can be removed? Are we using them?
