From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.piaf: init 0.1.0
Date: Mon, 01 Nov 2021 20:12:10 +0000
Message-ID: <143129.rc740498588@nixpkgs.nixlore.dev>
In-Reply-To: <143129.rc738051446@nixpkgs.nixlore.dev>
References: <143129@nixpkgs.nixlore.dev> <143129.rc738051446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143129#discussion_r740498588
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gluten/default.nix b/pkgs/development/ocaml-modules/gluten/default.nix
> @@ -0,0 +1,15 @@
> +{ callPackage
> +, bigstringaf
> +, faraday
> +}:
> +
> +(callPackage ./generic.nix { }) {

I have refactored the packages and added `piaf` which is the actual package which I was porting.
