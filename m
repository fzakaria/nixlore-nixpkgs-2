From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate use of stdenv.lib across Nixpkgs
Date: Sun, 24 Jan 2021 02:14:58 +0000
Message-ID: <108938.c766276368@nixpkgs.nixlore.dev>
In-Reply-To: <108938@nixpkgs.nixlore.dev>
References: <108938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108938#issuecomment-766276368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ for i in pkgs/*; do printf "%s %s\n" "$i" "$(rg '[sS]tdenv.*\.lib\b' "$i" | wc -l)"; done 
pkgs/applications 75
pkgs/build-support 36
pkgs/common-updater 0
pkgs/data 0
pkgs/desktops 0
pkgs/development 123
pkgs/games 19
pkgs/misc 8
pkgs/os-specific 4
pkgs/pkgs-lib 0
pkgs/servers 6
pkgs/shells 0
pkgs/stdenv 1
pkgs/test 0
pkgs/tools 12
pkgs/top-level 0
```
