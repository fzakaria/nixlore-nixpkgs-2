From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spooles: fix build on darwin
Date: Sun, 18 Oct 2020 20:26:27 +0000
Message-ID: <101031.rc507209314@nixpkgs.nixlore.dev>
In-Reply-To: <101031.rc507208646@nixpkgs.nixlore.dev>
References: <101031@nixpkgs.nixlore.dev> <101031.rc507208646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101031#discussion_r507209314
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/spooles/default.nix b/pkgs/development/libraries/science/math/spooles/default.nix
> @@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
>      ./spooles.patch
>    ];
>  
> +  postPatch = stdenv.lib.optionalString stdenv.cc.isClang ''

I _think_ so.
