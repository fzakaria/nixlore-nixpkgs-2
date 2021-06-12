From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.arp: 2.3.1 -> 2.3.2
Date: Sat, 12 Jun 2021 12:08:50 +0000
Message-ID: <125887.rc650385663@nixpkgs.nixlore.dev>
In-Reply-To: <125887.rc650384279@nixpkgs.nixlore.dev>
References: <125887@nixpkgs.nixlore.dev> <125887.rc650384279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125887#discussion_r650385663
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/arp/default.nix b/pkgs/development/ocaml-modules/arp/default.nix
> @@ -8,50 +8,50 @@
>  
>  buildDunePackage rec {
>    pname = "arp";
> -  version = "2.3.1";
> +  version = "2.3.2";
>  
> -  minimumOCamlVersion = "4.06";
> +  src = fetchFromGitHub {

Done.
