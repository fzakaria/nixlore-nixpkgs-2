From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.03] Firefox 79
Date: Wed, 05 Aug 2020 17:41:41 +0000
Message-ID: <94746.rc465895535@nixpkgs.nixlore.dev>
In-Reply-To: <94746@nixpkgs.nixlore.dev>
References: <94746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94746#discussion_r465895535
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -4,6 +4,7 @@
>  , bootstrapVersion
>  , bootstrapHashes
>  , selectRustPackage
> +, ...

I would rather just remove the `rustcPatches` attribute from the 1.44 file instead of adding this here.
