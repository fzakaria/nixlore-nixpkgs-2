From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Fri, 13 May 2022 13:17:14 +0000
Message-ID: <172136.rc872390726@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc872214252@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc872214252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r872390726
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/10.nix b/pkgs/applications/science/math/mathematica/10.nix
> @@ -2,6 +2,7 @@
>  , coreutils
>  , patchelf
>  , requireFile
> +, lang, meta, name, src, version

👍🏻  As I said: I do not have any strong opinions on that. Personally, my heuristic is to write something that `nixpkgs-fmt` wouldn't alter
