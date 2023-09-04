From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-gamesdk: install header file
Date: Mon, 04 Sep 2023 04:16:10 +0000
Message-ID: <232962.rc1314420088@nixpkgs.nixlore.dev>
In-Reply-To: <232962.rc1314379029@nixpkgs.nixlore.dev>
References: <232962@nixpkgs.nixlore.dev> <232962.rc1314379029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232962#discussion_r1314420088
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/discord-gamesdk/default.nix b/pkgs/development/libraries/discord-gamesdk/default.nix
> @@ -14,6 +15,10 @@ stdenv.mkDerivation rec {
>      stripRoot = false;
>    };
>  
> +  outputs = [ "out" "dev" ];
> +
> +  buildInputs = [ gcc.cc.libgcc ];

Done.
