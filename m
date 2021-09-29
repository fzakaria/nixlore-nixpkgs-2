From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ocamlPackages: update a bunch of libraries from the mirage universe
Date: Wed, 29 Sep 2021 11:50:25 +0000
Message-ID: <132550.rc718429259@nixpkgs.nixlore.dev>
In-Reply-To: <132550.rc718326248@nixpkgs.nixlore.dev>
References: <132550@nixpkgs.nixlore.dev> <132550.rc718326248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132550#discussion_r718429259
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/ppx.nix b/pkgs/development/ocaml-modules/cstruct/ppx.nix
> @@ -13,20 +12,8 @@ buildDunePackage {
>  
>    minimumOCamlVersion = "4.07";

Oh right, completely forgot that change happened. Maybe we should remove those treewide before 21.11 and make the old spelling a warning? Either way fixed.
