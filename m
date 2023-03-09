From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.roombapy: 1.6.5 -> 1.6.6
Date: Thu, 09 Mar 2023 23:55:26 +0000
Message-ID: <220403.rc1131772667@nixpkgs.nixlore.dev>
In-Reply-To: <220403@nixpkgs.nixlore.dev>
References: <220403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220403#discussion_r1131772667
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/roombapy/default.nix b/pkgs/development/python-modules/roombapy/default.nix
> @@ -20,7 +20,7 @@ buildPythonPackage rec {
>      owner = "pschmitt";
>      repo = "roombapy";
>      rev = version;
> -    sha256 = "sha256-Xjeh29U+FCzI5n/i5s6wC0B88Ktmb8pnNDdOzCiKWi4=";
> +    sha256 = "sha256-dfeMd/THlj2HQYcLPmeC3AWP3vR/6+8BFU1QtSu5xg4=";

```suggestion
    hash = "sha256-dfeMd/THlj2HQYcLPmeC3AWP3vR/6+8BFU1QtSu5xg4=";
```
