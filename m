From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark broken package broken
Date: Tue, 11 Apr 2023 09:23:49 +0000
Message-ID: <225441.rc1162539895@nixpkgs.nixlore.dev>
In-Reply-To: <225441.patch.a54a4bcac6cc@nixpkgs.nixlore.dev>
References: <225441@nixpkgs.nixlore.dev> <225441.patch.a54a4bcac6cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225441#discussion_r1162539895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/arp/default.nix b/pkgs/development/ocaml-modules/arp/default.nix
> @@ -62,6 +63,7 @@ buildDunePackage rec {
>    meta = with lib; {
>      description = "Address Resolution Protocol purely in OCaml";
>      homepage = "https://github.com/mirage/arp";
> +    broken = stdenv.isDarwin;

missing comment
