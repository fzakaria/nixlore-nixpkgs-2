From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wizer: init at 1.4.0
Date: Mon, 01 Aug 2022 17:41:08 +0000
Message-ID: <184597.rc934767959@nixpkgs.nixlore.dev>
In-Reply-To: <184597.patch.2dc5ed7cdd7d@nixpkgs.nixlore.dev>
References: <184597@nixpkgs.nixlore.dev> <184597.patch.2dc5ed7cdd7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184597#discussion_r934767959
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wizer/default.nix b/pkgs/development/tools/wizer/default.nix
> @@ -0,0 +1,31 @@
> +{ fetchCrate, lib, rustPlatform }:

Minor style nit, we usually put `lib` first though. (I switched the order of `fetchCrate` and `rustPlatform`, since the latter is used first. Feel free to not make that change, if you'd like -- it doesn't matter.)

```suggestion
{ lib, rustPlatform, fetchCrate }:
```
