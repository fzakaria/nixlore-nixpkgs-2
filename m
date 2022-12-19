From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsnake: init at 3.0.1
Date: Mon, 19 Dec 2022 21:13:57 +0000
Message-ID: <206906.rc1052640376@nixpkgs.nixlore.dev>
In-Reply-To: <206906.patch.cfde0671b9d7@nixpkgs.nixlore.dev>
References: <206906@nixpkgs.nixlore.dev> <206906.patch.cfde0671b9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206906#discussion_r1052640376
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nsnake/default.nix b/pkgs/games/nsnake/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, pkgs, lib}:

```suggestion
{ stdenv, fetchFromGitHub, pkgs, lib }:
```
Just a little whitespace typo.
