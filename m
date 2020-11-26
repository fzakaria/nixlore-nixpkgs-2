From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FusionInventory: 2.3.21 -> 2.6
Date: Thu, 26 Nov 2020 17:27:42 +0000
Message-ID: <102034.rc531161642@nixpkgs.nixlore.dev>
In-Reply-To: <102034.rc530673419@nixpkgs.nixlore.dev>
References: <102034@nixpkgs.nixlore.dev> <102034.rc530673419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102034#discussion_r531161642
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/fusion-inventory/default.nix b/pkgs/servers/monitoring/fusion-inventory/default.nix
> @@ -4,29 +4,15 @@
> [...]
> -    sha256 = "034clffcn0agx85macjgml4lyhvvck7idn94pqd2c77pk6crvw2y";
> +    sha256 = "12grxf56kha71p9rd4p6kfp247c91skv5l82ckjyis7lz3m2dsqc";
>    };
>  
> -  patches = [
> -    ./remove_software_test.patch
> -    # support for os-release file
> -    (fetchurl {

But the _are_ removed. I removed the complete `patches = [ ... ];` attribute. You were commenting on the removed part of the patch. ;)
