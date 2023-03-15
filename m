From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Wed, 15 Mar 2023 12:51:08 +0000
Message-ID: <221229.rc1137010726@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1136813944@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1136813944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1137010726
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,197 +1,397 @@
> [...]
> +        ;;
> +      *build*runner)
> +        exit 0
> +        ;;
> +      *build*configure)
> +        exit 0
> +        ;;
> +      *build*archives*)

I updated it to be a bit better, I'm okay with it now.
