From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Thu, 19 Oct 2023 16:45:15 +0000
Message-ID: <258684.rc1365843716@nixpkgs.nixlore.dev>
In-Reply-To: <258684.rc1365083597@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev> <258684.rc1365083597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#discussion_r1365843716
X-GitHub-Login: FliegendeWurst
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

Yes, the default will be updated eventually. I believe we try to keep most Python applications on the default version to reduce duplicated dependency packages.
