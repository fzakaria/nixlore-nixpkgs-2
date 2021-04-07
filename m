From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.24 -> 0.3.25
Date: Wed, 07 Apr 2021 00:34:27 +0000
Message-ID: <118701.rc608263463@nixpkgs.nixlore.dev>
In-Reply-To: <118701.patch.f94c84f84481@nixpkgs.nixlore.dev>
References: <118701@nixpkgs.nixlore.dev> <118701.patch.f94c84f84481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118701#discussion_r608263463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -75,11 +75,6 @@ let
>        ./0070-installed-tests-path.patch
>        # Add flag to specify configuration directory (different from the installation directory).
>        ./0080-pipewire-config-dir.patch
> -      # Fix JSON parser.
> -      (fetchpatch {

Please remove fetchpatch from inputs.
