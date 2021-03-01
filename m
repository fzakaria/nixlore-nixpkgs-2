From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit-qt-1: 0.112 -> 0.113 and drop the old qt4 version
Date: Mon, 01 Mar 2021 07:04:04 +0000
Message-ID: <114726.rc584483850@nixpkgs.nixlore.dev>
In-Reply-To: <114726.patch.1d8ffebb1133@nixpkgs.nixlore.dev>
References: <114726@nixpkgs.nixlore.dev> <114726.patch.1d8ffebb1133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114726#discussion_r584483850
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit-qt-1/default.nix b/pkgs/development/libraries/polkit-qt-1/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, cmake
> +, pkg-config
> +, polkit
> +, glib
> +, pcre
> +, libselinux
> +, libsepol
> +, utillinux

```suggestion
, util-linux
```
I think ofborg wants you to use the hyphenated name?
