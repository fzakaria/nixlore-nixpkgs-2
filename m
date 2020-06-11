From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_ssh_agent_auth: 0.10.3 -> 0.10.4
Date: Thu, 11 Jun 2020 15:17:46 +0000
Message-ID: <90142.rc438862881@nixpkgs.nixlore.dev>
In-Reply-To: <90142.rc438832704@nixpkgs.nixlore.dev>
References: <90142@nixpkgs.nixlore.dev> <90142.rc438832704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90142#discussion_r438862881
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_ssh_agent_auth/default.nix b/pkgs/os-specific/linux/pam_ssh_agent_auth/default.nix
> @@ -1,31 +1,22 @@
> -{ stdenv, fetchpatch, fetchurl, pam, openssl, perl }:
> +{ stdenv, fetchpatch, fetchgit, pam, openssl, perl }:
>  
>  stdenv.mkDerivation rec {
> -  name = "pam_ssh_agent_auth-0.10.3";
> +  name = "pam_ssh_agent_auth-git-master";

Probably.  I don't think this package will commonly get directly installed by `nix-env`, and on other places you don't care about version "downgrade" AFAIK.
