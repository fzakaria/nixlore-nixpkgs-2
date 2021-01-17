From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate use of stdenv.lib across Nixpkgs
Date: Sun, 17 Jan 2021 05:42:32 +0000
Message-ID: <108938.c761738415@nixpkgs.nixlore.dev>
In-Reply-To: <108938@nixpkgs.nixlore.dev>
References: <108938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108938#issuecomment-761738415
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status report
```
$ for i in pkgs/*; do printf "%s %s\n" "$i" "$(rg '[sS]tdenv\.lib' "$i" | wc -l)"; done 
pkgs/applications 2
pkgs/build-support 70
pkgs/common-updater 1
pkgs/data 0
pkgs/desktops 0
pkgs/development 30604
pkgs/games 0
pkgs/misc 0
pkgs/os-specific 452
pkgs/pkgs-lib 0
pkgs/servers 1
pkgs/shells 0
pkgs/stdenv 1
pkgs/test 8
pkgs/tools 1
pkgs/top-level 0
```
