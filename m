From: "pinn3" <pinn3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlwrap: 0.46 -> 0.46.1
Date: Tue, 09 May 2023 21:51:01 +0000
Message-ID: <216459.rc1189166266@nixpkgs.nixlore.dev>
In-Reply-To: <216459.patch.6fe39ee870b5@nixpkgs.nixlore.dev>
References: <216459@nixpkgs.nixlore.dev> <216459.patch.6fe39ee870b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216459#discussion_r1189166266
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rlwrap/default.nix b/pkgs/tools/misc/rlwrap/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    pname = "rlwrap";
> -  version = "0.46";
> +  version = "0.46.1";
>  
>    src = fetchFromGitHub {
>      owner = "hanslub42";
>      repo = "rlwrap";
>      rev = "v${version}";

Does this work? Noticed that the 0.46.1 tag doesn't have the `v` prefix:
https://github.com/hanslub42/rlwrap/tags
