From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Fri, 13 May 2022 11:57:23 +0000
Message-ID: <172136.rc872322037@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc872214252@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc872214252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r872322037
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/10.nix b/pkgs/applications/science/math/mathematica/10.nix
> @@ -2,6 +2,7 @@
>  , coreutils
>  , patchelf
>  , requireFile
> +, lang, meta, name, src, version

It was because `10.nix` already had more than one item per line. I have forced the same style for all of `10.nix`, `11.nix`, etc. I also grouped the arguments and sorted each group alphabetically.
