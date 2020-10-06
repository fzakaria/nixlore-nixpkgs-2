From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] embree: 3.11.0 -> 3.12.0
Date: Tue, 06 Oct 2020 17:15:02 +0000
Message-ID: <99728.rc500464564@nixpkgs.nixlore.dev>
In-Reply-To: <99728.patch.436be88e13fc@nixpkgs.nixlore.dev>
References: <99728@nixpkgs.nixlore.dev> <99728.patch.436be88e13fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99728#discussion_r500464564
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/embree/default.nix b/pkgs/development/libraries/embree/default.nix
> @@ -24,8 +24,14 @@ stdenv.mkDerivation rec {
>      "-DEMBREE_RAY_MASK=ON"
>    ];
>  
> +  postPatch = ''

Now there are two postPatch :-)
