From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kt: 12.1.0 -> 13.1.0
Date: Sat, 16 Apr 2022 07:08:23 +0000
Message-ID: <168860.rc851596329@nixpkgs.nixlore.dev>
In-Reply-To: <168860.rc851587867@nixpkgs.nixlore.dev>
References: <168860@nixpkgs.nixlore.dev> <168860.rc851587867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168860#discussion_r851596329
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kt/default.nix b/pkgs/tools/misc/kt/default.nix
> @@ -1,17 +1,21 @@
> -{ lib, fetchFromGitHub, buildGoPackage }:
> +{ lib, fetchFromGitHub, buildGoModule }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {

Per the nixpkgs manual
```
The function buildGoPackage builds legacy Go programs, not supporting Go modules.
```
