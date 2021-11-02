From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.13.1.41 -> 1.14.1.32
Date: Tue, 02 Nov 2021 19:11:08 +0000
Message-ID: <144267.rc741390688@nixpkgs.nixlore.dev>
In-Reply-To: <144267.rc741390470@nixpkgs.nixlore.dev>
References: <144267@nixpkgs.nixlore.dev> <144267.rc741390470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144267#discussion_r741390688
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = lib.optional (!withGUI) "-DSYNERGY_BUILD_LEGACY_GUI=OFF";

```
https://github.com/NixOS/nixpkgs/pull/144267

1 package failed to build:
synergyWithoutGUI

2 packages built:
quicksynergy synergy
```
