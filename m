From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkterm: init at 1.1.1
Date: Thu, 10 Mar 2022 19:44:14 +0000
Message-ID: <163581.rc824095264@nixpkgs.nixlore.dev>
In-Reply-To: <163581.patch.14f5d22b4e17@nixpkgs.nixlore.dev>
References: <163581@nixpkgs.nixlore.dev> <163581.patch.14f5d22b4e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163581#discussion_r824095264
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtkterm/default.nix b/pkgs/tools/misc/gtkterm/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitHub, meson, ninja, pkg-config, gtk3, vte, libgudev }:

```suggestion
{ stdenv, lib, fetchFromGitHub, meson, ninja, pkg-config, gtk3, vte, libgudev }:

```
