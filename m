From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joystickwake: init at 0.2.4
Date: Wed, 23 Jun 2021 12:13:26 +0000
Message-ID: <127879.rc657034100@nixpkgs.nixlore.dev>
In-Reply-To: <127879.rc657012579@nixpkgs.nixlore.dev>
References: <127879@nixpkgs.nixlore.dev> <127879.rc657012579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127879#discussion_r657034100
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/joystickwake/default.nix b/pkgs/tools/games/joystickwake/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, python3, fetchFromGitHub, withX11 ? true }:
> +python3.pkgs.buildPythonApplication rec {

From the application readme the library `xlib` is optional and from its logic I guess this would work in Wayland too.
Is there any way of indicating it as optional? (This is my first contribution on nixpkgs)
