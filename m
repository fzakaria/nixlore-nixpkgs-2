From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poke: 2.4 -> 3.0
Date: Sun, 29 Jan 2023 16:47:22 +0000
Message-ID: <212675.rc1090006388@nixpkgs.nixlore.dev>
In-Reply-To: <212675.patch.b9f438acaf9f@nixpkgs.nixlore.dev>
References: <212675@nixpkgs.nixlore.dev> <212675.patch.b9f438acaf9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212675#discussion_r1090006388
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -14,6 +13,10 @@
>  , textStylingSupport ? true
>  , dejagnu
>  
> +# to regenerate ./configure

`autoreconfHook` doesn't work?
