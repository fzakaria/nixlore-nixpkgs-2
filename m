From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please: 0.5.3 -> 0.5.4
Date: Sun, 26 Mar 2023 13:44:54 +0000
Message-ID: <220802.rc1148559773@nixpkgs.nixlore.dev>
In-Reply-To: <220802.rc1133418946@nixpkgs.nixlore.dev>
References: <220802@nixpkgs.nixlore.dev> <220802.rc1133418946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220802#discussion_r1148559773
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1224,6 +1224,7 @@ mapAliases ({
>    pkgconfig = pkg-config; # Added 2018-02-02, moved to aliases.nix 2021-01-18
>    pkgconfigUpstream = throw "'pkgconfigUpstream' has been renamed to/replaced by 'pkg-configUpstream'"; # Converted to throw 2022-02-22
>    planner = throw "planner has been removed from nixpkgs, as it is no longer developed and still uses python2/PyGTK"; # Added 2021-02-02
> +  pleaser = please; # Added 2023-03-12

These aliases are just a transitional measure.  They shouldn't be used and instead should be changed into a `throw` after some time, as you can see all around.  I don't see why introduce such an alias for a _new_ package.
