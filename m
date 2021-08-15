From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvirt: 7.0.0 -> 7.7.0
Date: Sun, 15 Aug 2021 23:00:22 +0000
Message-ID: <130805.rc689155559@nixpkgs.nixlore.dev>
In-Reply-To: <130805.rc681733510@nixpkgs.nixlore.dev>
References: <130805@nixpkgs.nixlore.dev> <130805.rc681733510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130805#discussion_r689155559
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -19684,10 +19684,10 @@ let
>  
>    SysVirt = buildPerlModule rec {
>      pname = "Sys-Virt";
> -    version = "7.0.0";
> +    version = "7.5.0";

It does not seem like SysVirt will be updated to 7.6.0 any time soon, it has been about 2 weeks and I have seen no sign of it 7.6.0 being released, so I decided to stick to 7.5.0.
