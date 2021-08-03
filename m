From: "anton-dessiatov" <anton-dessiatov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvirt: 7.0.0 -> 7.7.0
Date: Tue, 03 Aug 2021 12:58:59 +0000
Message-ID: <130805.rc681733510@nixpkgs.nixlore.dev>
In-Reply-To: <130805.patch.ae85018d8a73@nixpkgs.nixlore.dev>
References: <130805@nixpkgs.nixlore.dev> <130805.patch.ae85018d8a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130805#discussion_r681733510
X-GitHub-Login: anton-dessiatov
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

Does it need to be bumped to 7.6.0?
