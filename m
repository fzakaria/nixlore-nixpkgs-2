From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] raspberrypi: update firmware, linux, tools to latest (~2020-12-01)
Date: Sun, 27 Dec 2020 14:36:33 +0000
Message-ID: <107637.rc549120732@nixpkgs.nixlore.dev>
In-Reply-To: <107637.patch.e89369fae6fd@nixpkgs.nixlore.dev>
References: <107637@nixpkgs.nixlore.dev> <107637.patch.e89369fae6fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107637#discussion_r549120732
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libraspberrypi/default.nix b/pkgs/development/libraries/libraspberrypi/default.nix
> @@ -1,25 +1,31 @@
> -{ stdenv, cmake, fetchFromGitHub }:
> +{ stdenv

Sorry, this raced with https://github.com/NixOS/nixpkgs/pull/107689/files.

Can you incorporate the changes (`x86_64-linux` support) from there into here?
