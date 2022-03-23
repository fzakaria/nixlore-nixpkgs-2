From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wireplumber:_0.4.8_=E2=86=92_0.4.9?=
Date: Wed, 23 Mar 2022 01:41:41 +0000
Message-ID: <165305.rc832764895@nixpkgs.nixlore.dev>
In-Reply-To: <165305.patch.f8990c1bd615@nixpkgs.nixlore.dev>
References: <165305@nixpkgs.nixlore.dev> <165305.patch.f8990c1bd615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165305#discussion_r832764895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
> @@ -36,19 +36,9 @@ stdenv.mkDerivation rec {
> [...]
> +    sha256 = "sha256-U92ozuEUFJA416qKnalVowJuBjLRdORHfhmznGf1IFU=";
>    };
>  
> -  patches = [
> -    # backport a patch to fix hangs in some applications
> -    # ref: https://gitlab.freedesktop.org/pipewire/wireplumber/-/issues/213
> -    # FIXME: drop this in 0.4.9
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
