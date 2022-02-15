From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-theme-switcher: init at 0.1
Date: Tue, 15 Feb 2022 23:29:35 +0000
Message-ID: <160183.rc807404771@nixpkgs.nixlore.dev>
In-Reply-To: <160183.patch.50e6588e384b@nixpkgs.nixlore.dev>
References: <160183@nixpkgs.nixlore.dev> <160183.patch.50e6588e384b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160183#discussion_r807404771
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plasma-theme-switcher/default.nix b/pkgs/applications/misc/plasma-theme-switcher/default.nix
> @@ -0,0 +1,41 @@
> +{
> +  stdenv, lib, pkgs, fetchFromGitHub

we don't pass in `pkgs`, like this. please specify your actual dependencies here. e.g.
```
, cmake
, extra-cmake-modules
, qtbase
, kdeFrameworks
, wrapQtAppsHook
```
