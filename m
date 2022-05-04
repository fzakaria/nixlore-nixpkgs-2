From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use new style recursive mkDerivation
Date: Wed, 04 May 2022 14:50:48 +0000
Message-ID: <171540.rc864934221@nixpkgs.nixlore.dev>
In-Reply-To: <171540.patch.822630fceb1b@nixpkgs.nixlore.dev>
References: <171540@nixpkgs.nixlore.dev> <171540.patch.822630fceb1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171540#discussion_r864934221
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/android-file-transfer/default.nix b/pkgs/tools/filesystems/android-file-transfer/default.nix
> @@ -1,6 +1,5 @@
>  { lib
>  , stdenv
> -, mkDerivation

Its ok to use stdenv.mkDerivation instead, since `wrapQtAppsHook` is in `nativeBuildInputs` anyway.
