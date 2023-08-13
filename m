From: "liyangau" <liyangau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deck: add updateScript
Date: Sun, 13 Aug 2023 11:11:48 +0000
Message-ID: <248533.rc1292759148@nixpkgs.nixlore.dev>
In-Reply-To: <248533.rc1292681502@nixpkgs.nixlore.dev>
References: <248533@nixpkgs.nixlore.dev> <248533.rc1292681502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248533#discussion_r1292759148
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -23,6 +23,8 @@ in buildGoModule rec {
>  
>    vendorHash = "sha256-jhLZvusYpX5fW1NCmJtwE/p9/wTwzA2hbwt657VsZts=";
>  
> +  passthru.updateScript = ./update.sh;

I am curious to learn what's the general practice for maintaining a nixpkges for NixOS 

Let's say when there is no compatibility issues, do we do what is minimum to build the package or do we try to build the package as close to official ones as possible?
