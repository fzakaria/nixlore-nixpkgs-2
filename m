From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.39.7 -> 1.40.1
Date: Sun, 13 Dec 2026 15:56:31 +0000
Message-ID: <601905.rc4904916182@nixpkgs.nixlore.dev>
In-Reply-To: <601905.patch.6a5c82e28e4d@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.patch.6a5c82e28e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4904916182
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213155631.vCtmXyJ-1kM2gWSXe5Se2tYNkaYEmjtYPohGb74ORFk@z>

> diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
> @@ -66,6 +53,6 @@ stdenv.mkDerivation {
>        platforms
>        ;
>  
> -    broken = !(lib.versionAtLeast kernel.version "6.16" && lib.versionOlder kernel.version "7.4");

Kernel 7.4 is not released yet but I tested on 7.4.0-rc6 and it works.
