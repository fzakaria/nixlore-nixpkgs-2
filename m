From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: 4.1.0 -> 5.0.1
Date: Wed, 03 Aug 2022 06:38:24 +0000
Message-ID: <183607.rc936288578@nixpkgs.nixlore.dev>
In-Reply-To: <183607.rc935732954@nixpkgs.nixlore.dev>
References: <183607@nixpkgs.nixlore.dev> <183607.rc935732954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183607#discussion_r936288578
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/czkawka/default.nix b/pkgs/tools/misc/czkawka/default.nix
> @@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
>      pango
>      gdk-pixbuf
>      atk
> -    gtk3
> +    gtk4
>    ];

Thanks, it is building fine with these changes. I'll push the updated commit.
