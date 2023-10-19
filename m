From: "shadeyg56" <shadeyg56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Thu, 19 Oct 2023 14:31:30 +0000
Message-ID: <258684.rc1365647412@nixpkgs.nixlore.dev>
In-Reply-To: <258684.rc1365083597@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev> <258684.rc1365083597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#discussion_r1365647412
X-GitHub-Login: shadeyg56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
> @@ -1,17 +1,21 @@
> -{ lib, python3Packages, fetchFromGitHub, substituteAll }:
> +{ lib, pkgs, python310Packages, fetchFromGitHub, substituteAll }:
>  
> -python3Packages.buildPythonPackage rec {
> +python310Packages.buildPythonPackage rec {

No reason in particular. Currently, they are on the same version but I assume the default `python3` will be updated eventually?
