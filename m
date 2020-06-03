From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add {pkgsMusl,pkgsStatic}.stdenv to build on hydra
Date: Wed, 03 Jun 2020 18:22:13 +0000
Message-ID: <89425.rc434766731@nixpkgs.nixlore.dev>
In-Reply-To: <89425.rc434766424@nixpkgs.nixlore.dev>
References: <89425@nixpkgs.nixlore.dev> <89425.rc434766424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89425#discussion_r434766731
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -72,6 +72,9 @@ let
>                jobs.wireshark.x86_64-darwin
>                jobs.transmission-gtk.x86_64-darwin
>  
> +              # Musl
> +              jobs.pkgsMusl.stdenv.x86_64-linux

but after doing (2), it will be in the jobset without being an actual blocker
