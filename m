From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libvirt: 6.3.0 -> 6.6.0
Date: Thu, 01 Oct 2020 10:28:01 +0000
Message-ID: <99043.rc498142212@nixpkgs.nixlore.dev>
In-Reply-To: <99043.rc498140228@nixpkgs.nixlore.dev>
References: <99043@nixpkgs.nixlore.dev> <99043.rc498140228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99043#discussion_r498142212
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -18419,8 +18419,8 @@ let
> [...]
>      version = "6.3.0";
> -    src = assert version == pkgs.libvirt.version; fetchgit {
> -      url = "git://libvirt.org/libvirt-perl.git";
> +    src = fetchgit {
> +      url = "https://gitlab.com/libvirt/libvirt-perl.git";
>        rev = "v${version}";
>        sha256 = "0m75g0kf2dmllx5c1wxzszm1zakiqjighcsjbgq66674pvqf5mk7";
>      };

Agreed.
