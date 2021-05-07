From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-rec: init at 0.5.2
Date: Fri, 07 May 2021 23:12:08 +0000
Message-ID: <121699.rc628601666@nixpkgs.nixlore.dev>
In-Reply-To: <121699.rc628578923@nixpkgs.nixlore.dev>
References: <121699@nixpkgs.nixlore.dev> <121699.rc628578923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121699#discussion_r628601666
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/t-rec/default.nix b/pkgs/misc/t-rec/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  binPath = lib.makeBinPath [
> +    imagemagick
> +    ffmpeg
> +  ];
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "t-rec";
> +  version = "0.5.2";

@aanderse I've updated it! :) It's a great tool. It's been a bit of a challenge to create GIFs that I can embed within the twitter size limits, sadly.

@sassman Generally updates to this are "Pull nixpkgs, update the version number, try to build it with `nix build .#t-rec`, wait for a sha error, update it, repeat until the package builds and runs, commit with `t-rec: 0.5.2 -> 0.6.0` or similar"
