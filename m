From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mat2: 0.13.0 -> 0.13.1
Date: Sat, 07 Jan 2023 20:22:00 +0000
Message-ID: <209546.rc1064043310@nixpkgs.nixlore.dev>
In-Reply-To: <209546.patch.68fa297be751@nixpkgs.nixlore.dev>
References: <209546@nixpkgs.nixlore.dev> <209546.patch.68fa297be751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209546#discussion_r1064043310
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
> @@ -49,16 +49,6 @@ buildPythonPackage rec {
>      ./executable-name.patch
>      # hardcode path to mat2 executable
>      ./tests.patch
> -    # fix gobject-introspection typelib path for Nautilus extension
> -    (substituteAll {
> -      src = ./fix_poppler.patch;

the patch is deleted, but the file remains... Is this wanted?
Did you test the nautilus-plugin? because below you remove the nautilus-extension as well.
