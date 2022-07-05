From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.netchannel:_2.0.0_=E2=86=92_2.1.1?= =?utf-8?q?;_ocamlPackages.mirage-xen:_6.0.0_=E2=86=92_7.2.0?=
Date: Tue, 05 Jul 2022 13:13:26 +0000
Message-ID: <180201.rc913782642@nixpkgs.nixlore.dev>
In-Reply-To: <180201.patch.6fcbb3cab8b7@nixpkgs.nixlore.dev>
References: <180201@nixpkgs.nixlore.dev> <180201.patch.6fcbb3cab8b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180201#discussion_r913782642
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/netchannel/default.nix b/pkgs/development/ocaml-modules/netchannel/default.nix
> @@ -17,15 +17,13 @@
>  
>  buildDunePackage rec {

Removed dependencies:

* rresult

New dependencies (probably propagated already?):

* macaddr
* lwt-dllist
* result
