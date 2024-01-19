From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python310Packages.manim-voiceover 0.3.0
Date: Fri, 19 Jan 2024 21:54:03 +0000
Message-ID: <217532.rc1459843518@nixpkgs.nixlore.dev>
In-Reply-To: <217532.patch.bf5d7f2cc497@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev> <217532.patch.bf5d7f2cc497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532#discussion_r1459843518
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dotenv-0_21/default.nix b/pkgs/development/python-modules/python-dotenv-0_21/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pytestCheckHook
> +, pythonOlder
> +, sh
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-dotenv";
> +  version = "0.21.0";

I really dislike doing this but manim-voiceover is expecting a version < 0.22 and >= 0.21 and I don't know how to do that properly.
This file is taken from commit 000bf335745ae7af84e17ff6be401867e9180a5d of nixpkgs
Help welcome :)
