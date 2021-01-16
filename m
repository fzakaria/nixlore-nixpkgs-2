From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/os-specific: stdenv.lib -> lib
Date: Sat, 16 Jan 2021 17:46:59 +0000
Message-ID: <109490.rc558980291@nixpkgs.nixlore.dev>
In-Reply-To: <109490.patch.16d91ee628d7@nixpkgs.nixlore.dev>
References: <109490@nixpkgs.nixlore.dev> <109490.patch.16d91ee628d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109490#discussion_r558980291
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -10,14 +10,14 @@
>  # hardware problems with a new one.
>  
>  # Configuration
> -{ stdenv, version
> +{ lib, stdenv, version

@jonringer This was a change I had to do manually to fix the evaluation error at some point.
