From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipewire: 0.3.63 -> 0.3.64
Date: Thu, 12 Jan 2023 16:58:48 +0000
Message-ID: <210351.rc1068372490@nixpkgs.nixlore.dev>
In-Reply-To: <210351.patch.202c6e572054@nixpkgs.nixlore.dev>
References: <210351@nixpkgs.nixlore.dev> <210351.patch.202c6e572054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210351#discussion_r1068372490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -102,19 +102,6 @@ let
>        ./0090-pipewire-config-template-paths.patch
>        # Place SPA data files in lib output to avoid dependency cycles
>        ./0095-spa-data-dir.patch
> -
> -      # FIXME: backports, remove after 0.3.64
> -      # fix bluetooth issues
> -      (fetchpatch {

Please remove the unused fetchpatch from inputs.
