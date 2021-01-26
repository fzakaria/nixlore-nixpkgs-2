From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byrd: init at git-20200312
Date: Tue, 26 Jan 2021 08:06:16 +0000
Message-ID: <110831.rc564314317@nixpkgs.nixlore.dev>
In-Reply-To: <110831.patch.4b01132b14eb@nixpkgs.nixlore.dev>
References: <110831@nixpkgs.nixlore.dev> <110831.patch.4b01132b14eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110831#discussion_r564314317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/byrd/default.nix b/pkgs/applications/terminal-emulators/byrd/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, vte, libconfig, glib, pkgconfig }:

```suggestion
{ stdenv, fetchFromGitHub, vte, libconfig, glib, pkg-config }:
```
