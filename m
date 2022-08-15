From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 13:06:41 +0000
Message-ID: <186564.rc945709049@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945709049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
> @@ -16,7 +16,7 @@ let
>    buildInputs = [
>      fuse bison flex openssl ncurses readline
>      libtool pkg-config zlib libaio libxml2

```suggestion
    zlib libaio libxml2
```
