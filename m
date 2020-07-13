From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammy: init at 0.9.58
Date: Mon, 13 Jul 2020 16:45:22 +0000
Message-ID: <93029.rc453786214@nixpkgs.nixlore.dev>
In-Reply-To: <93029.patch.c3d8b83bc0b1@nixpkgs.nixlore.dev>
References: <93029@nixpkgs.nixlore.dev> <93029.patch.c3d8b83bc0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93029#discussion_r453786214
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gammy/default.nix b/pkgs/tools/misc/gammy/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, qmake, libXxf86vm, wrapQtAppsHook, ... }:

`callPackage` only passes the requested arguments so ellipsis is not needed.

```suggestion
{ stdenv, fetchFromGitHub, qmake, libXxf86vm, wrapQtAppsHook }:
```
