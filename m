From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 24 Oct 2021 12:14:12 +0000
Message-ID: <142698.rc735109745@nixpkgs.nixlore.dev>
In-Reply-To: <142698.rc735046397@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.rc735046397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r735109745
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, isPyPy
> +, pkgs
> +}:
> +let
> +  inherit (lib) licenses maintainers;
> +in

Yeah, in this case no problems but there is an old PR reducing the usage of `with` that gave better readability and solved a lot of scope issues when debugging.

I've done a refactor a few days ago to apply this concept in my dotfiles. This is still stuck in my mind.
