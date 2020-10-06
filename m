From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key: init at 2.6.3
Date: Tue, 06 Oct 2020 15:38:12 +0000
Message-ID: <99761.rc500399625@nixpkgs.nixlore.dev>
In-Reply-To: <99761.patch.a3022613181f@nixpkgs.nixlore.dev>
References: <99761@nixpkgs.nixlore.dev> <99761.patch.a3022613181f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99761#discussion_r500399625
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/key/default.nix b/pkgs/applications/science/logic/key/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +, fetchurl
> +, unzip
> +, jdk
> +, ant
> +, jre
> +, makeWrapper
> +, runCommand
> +, key

Not sure if that's a good idea, but it gets the job done without a callPackage (which essentially does the same thing...)
