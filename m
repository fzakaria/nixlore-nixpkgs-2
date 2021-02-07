From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: 20200314 -> 20201107
Date: Sun, 07 Feb 2021 16:14:29 +0000
Message-ID: <112308.rc571640712@nixpkgs.nixlore.dev>
In-Reply-To: <112308.patch.a1feb58b7fec@nixpkgs.nixlore.dev>
References: <112308@nixpkgs.nixlore.dev> <112308.patch.a1feb58b7fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112308#discussion_r571640712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fontforge/default.nix b/pkgs/tools/misc/fontforge/default.nix
> @@ -15,25 +15,13 @@ assert withGTK -> withGUI;
> [...]
>    };
>  
> -  patches = [
> -    # Unreleased fix for https://github.com/fontforge/fontforge/issues/4229
> -    # which is required to fix an uninterposated `${CMAKE_INSTALL_PREFIX}/lib`, see
> -    # see https://github.com/nh2/static-haskell-nix/pull/98#issuecomment-665395399
> -    # TODO: Remove https://github.com/fontforge/fontforge/pull/4232 is in a release.
> -    (fetchpatch {

Please remove fetchpatch from inputs.
