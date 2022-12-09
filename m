From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nettigo-air-monitor: add changelog to meta
Date: Fri, 09 Dec 2022 17:37:10 +0000
Message-ID: <198514.rc1044675344@nixpkgs.nixlore.dev>
In-Reply-To: <198514.rc1043977741@nixpkgs.nixlore.dev>
References: <198514@nixpkgs.nixlore.dev> <198514.rc1043977741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198514#discussion_r1044675344
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nettigo-air-monitor/default.nix b/pkgs/development/python-modules/nettigo-air-monitor/default.nix
> @@ -47,6 +47,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Python module to get air quality data from Nettigo Air Monitor devices";
>      homepage = "https://github.com/bieniu/nettigo-air-monitor";
> +    chnagelog = "https://github.com/bieniu/nettigo-air-monitor/releases/tag/${version}";

Thanks, fixed.
