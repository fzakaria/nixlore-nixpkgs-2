From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate use of stdenv.lib across Nixpkgs
Date: Sun, 17 Jan 2021 07:45:18 +0000
Message-ID: <108938.c761749463@nixpkgs.nixlore.dev>
In-Reply-To: <108938@nixpkgs.nixlore.dev>
References: <108938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108938#issuecomment-761749463
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/108938#issuecomment-757474285
```
for i in pkgs/*; do printf "%s %s\n" "$i" "$(rg '[sS]tdenv.*\.lib' "$i" | wc -l)"; done 
pkgs/applications 115
pkgs/build-support 85
pkgs/common-updater 1
pkgs/data 6
pkgs/desktops 0
pkgs/development 30767
pkgs/games 24
pkgs/misc 11
pkgs/os-specific 467
pkgs/pkgs-lib 0
pkgs/servers 10
pkgs/shells 4
pkgs/stdenv 9
pkgs/test 15
pkgs/tools 36
pkgs/top-level 23
```
