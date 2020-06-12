From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_ssh_agent_auth: 0.10.3 -> 0.10.4
Date: Fri, 12 Jun 2020 09:09:03 +0000
Message-ID: <90142.rc439301926@nixpkgs.nixlore.dev>
In-Reply-To: <90142.rc438832704@nixpkgs.nixlore.dev>
References: <90142@nixpkgs.nixlore.dev> <90142.rc438832704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90142#discussion_r439301926
X-GitHub-Login: edolstra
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

You can use a version like `20200612` or whatever the date of git master is.
