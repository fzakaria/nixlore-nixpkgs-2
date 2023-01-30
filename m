From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gsl,tbb: split output
Date: Mon, 30 Jan 2023 16:06:23 +0000
Message-ID: <212787.rc1090830623@nixpkgs.nixlore.dev>
In-Reply-To: <212787.rc1090823574@nixpkgs.nixlore.dev>
References: <212787@nixpkgs.nixlore.dev> <212787.rc1090823574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212787#discussion_r1090830623
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsl/default.nix b/pkgs/development/libraries/gsl/default.nix
> @@ -9,10 +9,16 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-3LD71DBIgyt1f/mUJpGo3XACbV2g/4VgHlJof23us0s=";
>    };
>  
> +  outputs = [ "out" "dev" ];

fixed
