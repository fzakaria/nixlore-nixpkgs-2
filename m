From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-cli: init 20200106
Date: Mon, 02 Aug 2021 00:11:16 +0000
Message-ID: <131275.rc680587744@nixpkgs.nixlore.dev>
In-Reply-To: <131275.patch.88cb7c8f6329@nixpkgs.nixlore.dev>
References: <131275@nixpkgs.nixlore.dev> <131275.patch.88cb7c8f6329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131275#discussion_r680587744
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, fetchFromGitHub, jansson, lib, libconfig, libevent, libgcrypt, lua, lua53Packages, openssl, pkg-config
> +, python3, readline, runtimeShell, zlib

```suggestion
, python3, readline, makeWrapper, zlib
```
