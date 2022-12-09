From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nettigo-air-monitor: add changelog to meta
Date: Fri, 09 Dec 2022 01:31:35 +0000
Message-ID: <198514.rc1043977741@nixpkgs.nixlore.dev>
In-Reply-To: <198514.patch.b6d241f018dc@nixpkgs.nixlore.dev>
References: <198514@nixpkgs.nixlore.dev> <198514.patch.b6d241f018dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198514#discussion_r1043977741
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nettigo-air-monitor/default.nix b/pkgs/development/python-modules/nettigo-air-monitor/default.nix
> @@ -47,6 +47,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Python module to get air quality data from Nettigo Air Monitor devices";
>      homepage = "https://github.com/bieniu/nettigo-air-monitor";
> +    chnagelog = "https://github.com/bieniu/nettigo-air-monitor/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/bieniu/nettigo-air-monitor/releases/tag/${version}";
```
