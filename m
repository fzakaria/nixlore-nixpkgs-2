From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_ssh_agent_auth: 0.10.3 -> 0.10.4
Date: Thu, 11 Jun 2020 14:39:25 +0000
Message-ID: <90142.rc438836030@nixpkgs.nixlore.dev>
In-Reply-To: <90142.rc438832704@nixpkgs.nixlore.dev>
References: <90142@nixpkgs.nixlore.dev> <90142.rc438832704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90142#discussion_r438836030
X-GitHub-Login: wmertens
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

The problem is that they didn't update the version, so their version number is lower than the original but they have more fixes :-( should I just use their version?
