From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 16:50:42 +0000
Message-ID: <141883.rc730286270@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r730286270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
> @@ -0,0 +1,265 @@
> [...]
> +3. Check that the new packages build correctly.
> +4. Commit the changes and open a pull request.
> +
> +*/
> +
> +{ newScope
> +, lib, stdenv, fetchurl, fetchgit, fetchpatch, fetchFromGitHub, makeSetupHook, makeWrapper
> +, bison, cups ? null, harfbuzz, libGL, perl

```suggestion
, bison, cups, harfbuzz, libGL, perl
```
