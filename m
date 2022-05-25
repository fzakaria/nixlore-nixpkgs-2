From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Wed, 25 May 2022 20:26:13 +0000
Message-ID: <153665.rc882086850@nixpkgs.nixlore.dev>
In-Reply-To: <153665.patch.d675eefdb0b4@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.patch.d675eefdb0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r882086850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -1,48 +1,55 @@
>  { stdenv, lib, makeWrapper, p7zip
>  , gawk, util-linux, xorg, glib, dbus-glib, zlib
>  , kernel ? null, libsOnly ? false
> -, undmg, fetchurl
> +, fetchurl, undmg, perl, autoPatchelfHook
>  }:
>  
>  assert (!libsOnly) -> kernel != null;

```suggestion
```
kernel is never null under normal circumstances.
