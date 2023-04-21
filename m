From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark broken package broken
Date: Fri, 21 Apr 2023 19:05:50 +0000
Message-ID: <225441.rc1174085742@nixpkgs.nixlore.dev>
In-Reply-To: <225441.rc1162539895@nixpkgs.nixlore.dev>
References: <225441@nixpkgs.nixlore.dev> <225441.rc1162539895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225441#discussion_r1174085742
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/arp/default.nix b/pkgs/development/ocaml-modules/arp/default.nix
> @@ -62,6 +63,7 @@ buildDunePackage rec {
>    meta = with lib; {
>      description = "Address Resolution Protocol purely in OCaml";
>      homepage = "https://github.com/mirage/arp";
> +    broken = stdenv.isDarwin;

Fixed in #226657.
