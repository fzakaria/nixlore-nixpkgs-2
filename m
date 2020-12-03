From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pianobooster: Fix 'Could not find the Qt platform plugin "xcb" in ""' for
Date: Thu, 03 Dec 2020 12:59:10 +0000
Message-ID: <105663.rc535206638@nixpkgs.nixlore.dev>
In-Reply-To: <105663.patch.4a0337f20640@nixpkgs.nixlore.dev>
References: <105663@nixpkgs.nixlore.dev> <105663.patch.4a0337f20640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105663#discussion_r535206638
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pianobooster/default.nix b/pkgs/applications/audio/pianobooster/default.nix
> @@ -1,8 +1,9 @@
>  { stdenv, fetchFromGitHub, cmake, pkg-config, qttools
> -, alsaLib, ftgl, libGLU, libjack2, qtbase, rtmidi
> +, alsaLib, ftgl, libGLU, libjack2, qtbase, rtmidi,
> +mkDerivation

```suggestion
, alsaLib, ftgl, libGLU, libjack2, qtbase, rtmidi
, mkDerivation
```
This fits convention better
