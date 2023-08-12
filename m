From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: disable broken test under clang
Date: Sat, 12 Aug 2023 08:21:58 +0000
Message-ID: <248537.rc1292154292@nixpkgs.nixlore.dev>
In-Reply-To: <248537.rc1291761543@nixpkgs.nixlore.dev>
References: <248537@nixpkgs.nixlore.dev> <248537.rc1291761543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248537#discussion_r1292154292
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
> @@ -21,22 +21,24 @@ stdenv.mkDerivation rec {
>      "-DBUILD_SHARED_LIBS=ON"
>    ];
>  
> -  # TODO: Re-enable Darwin tests once we're on a release that has https://github.com/google/glog/issues/709#issuecomment-960381653 fixed
> -  doCheck = !stdenv.isDarwin;

I don't know why but for some reason I thought this was on by default now.
