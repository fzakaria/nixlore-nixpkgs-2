From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libvirt: 6.3.0 -> 6.6.0
Date: Mon, 28 Sep 2020 22:21:54 +0000
Message-ID: <99043.rc496268566@nixpkgs.nixlore.dev>
In-Reply-To: <99043.patch.af8409fc0a7b@nixpkgs.nixlore.dev>
References: <99043@nixpkgs.nixlore.dev> <99043.patch.af8409fc0a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99043#discussion_r496268566
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -17,34 +17,38 @@ let
> [...]
>          rev = "v${version}";
> -        sha256 = "129b3p72jlb40dsidak3nvpssv75xx2v99y63gzp5k074fp8y8x4";
> +        sha256 = "09hsbm2qmx0jfmm418rf5lx374g85bwgg0kzlga62x5180jhsssn";
>          fetchSubmodules = true;
>        };
>  
> -  patches = [
> -    ./0001-Fix-build-with-libtirpc.patch

Note to reviewers: this patch is in the 6.6.0 release.
