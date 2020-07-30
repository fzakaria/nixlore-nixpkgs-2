From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvheadend: include dtv scan tables
Date: Thu, 30 Jul 2020 13:45:54 +0000
Message-ID: <94155.rc463007336@nixpkgs.nixlore.dev>
In-Reply-To: <94155.patch.2245c589e9fa@nixpkgs.nixlore.dev>
References: <94155@nixpkgs.nixlore.dev> <94155.patch.2245c589e9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94155#discussion_r463007336
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tvheadend/default.nix b/pkgs/servers/tvheadend/default.nix
> @@ -1,10 +1,22 @@
>  { stdenv, fetchFromGitHub, cmake, makeWrapper, pkgconfig
>  , avahi, dbus, gettext, git, gnutar, gzip, bzip2, ffmpeg_3, libiconv, openssl, python
> -, which, zlib }:
> +, v4l_utils, which, zlib }:

```suggestion
, v4l-utils, which, zlib }:
```
