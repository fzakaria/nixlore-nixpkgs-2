From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libvirt: 6.3.0 -> 6.6.0
Date: Thu, 01 Oct 2020 10:49:32 +0000
Message-ID: <99043.rc498153233@nixpkgs.nixlore.dev>
In-Reply-To: <99043.patch.54de740a87a3@nixpkgs.nixlore.dev>
References: <99043@nixpkgs.nixlore.dev> <99043.patch.54de740a87a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99043#discussion_r498153233
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -18419,10 +18419,9 @@ let
>    SysVirt = buildPerlModule rec {
>      pname = "Sys-Virt";
>      version = "6.3.0";
> -    src = assert version == pkgs.libvirt.version; fetchgit {

Note to reviewers: Sys-Virt-6.3.0 builds correctly with `libvirt-6.6.0` (and should also build with `libvirt-6.7.0`) because there were no API changes in those releases.  Because of this reason there are no Sys-Virt-6.6.0 or Sys-Virt-6.7.0 releases.
