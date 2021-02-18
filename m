From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: fix cross-compilation
Date: Thu, 18 Feb 2021 11:30:29 +0000
Message-ID: <113263.rc578342631@nixpkgs.nixlore.dev>
In-Reply-To: <113263.rc577907532@nixpkgs.nixlore.dev>
References: <113263@nixpkgs.nixlore.dev> <113263.rc577907532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113263#discussion_r578342631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -60,15 +64,27 @@ stdenv.mkDerivation rec {
> [...]
> +    wafHook
>      pkg-config
>      bison
>      flex
>      perl
>      perl.pkgs.ParseYapp
>      libxslt
> +    glibc # rpcgen

```
error: Package ‘glibc-2.32-35’ in /Users/user/nixpkgs/pkgs/development/libraries/glibc/default.nix:149 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
