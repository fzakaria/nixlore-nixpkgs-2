From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Fri, 05 Nov 2021 19:48:36 +0000
Message-ID: <144772.rc743936578@nixpkgs.nixlore.dev>
In-Reply-To: <144772.patch.5e4c4fe76ed6@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev> <144772.patch.5e4c4fe76ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#discussion_r743936578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-core/default.nix b/pkgs/development/embedded/arduino/arduino-core/default.nix
> @@ -1,87 +1,10 @@
> [...]
> -, gtk2
> -, libpng12
> -, expat
> -, freetype
> -, cairo
> -, udev
> -}:
> +{ lib, newScope, fetchFromGitHub, withGui ? false, withTeensyduino ? false, gtk3 ? null }:

```suggestion
{ lib, newScope, fetchFromGitHub, withGui ? false, withTeensyduino ? false, gtk3 }:
```
