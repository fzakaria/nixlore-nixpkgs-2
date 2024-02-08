From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Thu, 08 Feb 2024 17:41:38 +0000
Message-ID: <244907.rc1483361741@nixpkgs.nixlore.dev>
In-Reply-To: <244907.patch.e03a2aa569e5@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.patch.e03a2aa569e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1483361741
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-bootloader-options.nix b/nixos/lib/make-bootloader-options.nix
> @@ -0,0 +1,35 @@
> +{ lib }:
> +/* Build a bootloader set of options */

I'd prefer a module instead of module generation. Morally it definitely should, but not sure if the existing option structure and its use are receptive to a change to submodules. (Not in `attrsOf`; just submodules)
