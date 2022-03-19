From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libressl: 3.4.2 -> 3.4.3, drop 3.2
Date: Sat, 19 Mar 2022 13:47:21 +0000
Message-ID: <164291.rc830486019@nixpkgs.nixlore.dev>
In-Reply-To: <164291.rc827297619@nixpkgs.nixlore.dev>
References: <164291@nixpkgs.nixlore.dev> <164291.rc827297619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164291#discussion_r830486019
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19501,11 +19501,8 @@ with pkgs;
>    openvdb = callPackage ../development/libraries/openvdb {};
>  
>    inherit (callPackages ../development/libraries/libressl { })
> -    libressl_3_2

Pushed this. Apologies @fpletz , just wanted to get a bit of a move on with this.
