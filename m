From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.holidays: fix build by adding korean-lunar-calendar dependency
Date: Mon, 14 Sep 2020 19:35:08 +0000
Message-ID: <97845.rc488173295@nixpkgs.nixlore.dev>
In-Reply-To: <97845.rc488120359@nixpkgs.nixlore.dev>
References: <97845@nixpkgs.nixlore.dev> <97845.rc488120359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97845#discussion_r488173295
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/korean-lunar-calendar/default.nix b/pkgs/development/python-modules/korean-lunar-calendar/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv

I heavily prefer keeping `stdenv` around (and wish everyone did) because I'm forever having to dig into `if stdenv.isDarwin...`, `if stdenv.cc.isClang...` and the like.
