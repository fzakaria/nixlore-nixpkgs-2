From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Arcan updates
Date: Sun, 28 Nov 2021 05:30:56 +0000
Message-ID: <147507.rc757845573@nixpkgs.nixlore.dev>
In-Reply-To: <147507.rc757832553@nixpkgs.nixlore.dev>
References: <147507@nixpkgs.nixlore.dev> <147507.rc757832553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147507#discussion_r757845573
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/pipeworld/default.nix b/pkgs/desktops/arcan/pipeworld/default.nix
> @@ -5,13 +5,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "pipeworld";
> -  version = "0.pre+unstable=2021-08-01";
> +  version = "0.pre+date=2021-11-26";

For all the relevant things, there is no such standard for versions. So, there is little to no problem modifying them here.

Also, I am modifying only packages with new releases. Nothing will be lost.
