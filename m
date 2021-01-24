From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sun, 24 Jan 2021 05:02:43 +0000
Message-ID: <100066.rc563238235@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r563238235
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
> @@ -42,30 +28,4 @@ in
>    templates = mkLib "templates";
>    footprints = mkLib "footprints";
>    packages3d = mkLib "packages3d";
> -
> -  # i18n is a special case, not actually a library

i think this description of i18n being optional, separate and only found via a relative path should have been retained
