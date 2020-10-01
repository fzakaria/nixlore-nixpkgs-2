From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libvirt: 6.3.0 -> 6.6.0
Date: Thu, 01 Oct 2020 10:08:33 +0000
Message-ID: <99043.rc498131325@nixpkgs.nixlore.dev>
In-Reply-To: <99043.rc498130577@nixpkgs.nixlore.dev>
References: <99043@nixpkgs.nixlore.dev> <99043.rc498130577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99043#discussion_r498131325
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -18419,8 +18419,8 @@ let
>    SysVirt = buildPerlModule rec {
>      pname = "Sys-Virt";
>      version = "6.3.0";
> -    src = assert version == pkgs.libvirt.version; fetchgit {
> -      url = "git://libvirt.org/libvirt-perl.git";
> +    src = fetchgit {
> +      url = "https://gitlab.com/libvirt/libvirt-perl.git";

TIL about `fetchFromGitLab`. I'll replace it.  Thanks.
