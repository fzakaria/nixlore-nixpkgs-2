From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: fix cross compiling
Date: Tue, 22 Jun 2021 11:14:23 +0000
Message-ID: <127782.rc656118782@nixpkgs.nixlore.dev>
In-Reply-To: <127782.rc656108778@nixpkgs.nixlore.dev>
References: <127782@nixpkgs.nixlore.dev> <127782.rc656108778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127782#discussion_r656118782
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
> @@ -31,6 +31,9 @@ stdenv.mkDerivation rec {
>      sha256 = "0143ylfk7zsl3xmiasb768238gr582cfhsgv3p0h0f13bp8d6q09";
>    };
>  
> +  # See https://github.com/tmux/tmux/pull/2755
> +  patches = [ ./cross.patch ];

Done.
