From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grc: use installShellFiles
Date: Thu, 10 Nov 2022 10:38:55 +0000
Message-ID: <200483.rc1018933992@nixpkgs.nixlore.dev>
In-Reply-To: <200483.patch.5bdef060bafb@nixpkgs.nixlore.dev>
References: <200483@nixpkgs.nixlore.dev> <200483.patch.5bdef060bafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200483#discussion_r1018933992
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grc/default.nix b/pkgs/tools/misc/grc/default.nix
> @@ -1,7 +1,4 @@
> -{ lib
> -, fetchFromGitHub
> -, buildPythonApplication
> -}:
> +{ lib, fetchFromGitHub, buildPythonApplication, installShellFiles }:

Keep one argument per line.

The argument should be obvious after all those years: your diff has four lines, whereas adding `installShellFiles` in the next line generate only one
