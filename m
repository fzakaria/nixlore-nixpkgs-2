From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Mon, 31 Jan 2022 06:38:16 +0000
Message-ID: <152069.rc795379227@nixpkgs.nixlore.dev>
In-Reply-To: <152069.rc795344540@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.rc795344540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r795379227
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seafobj/default.nix b/pkgs/development/python-modules/seafobj/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchpatch, fetchFromGitHub, python3Packages }:

No `python3Packages`!
Otherwise python39.pkgs.sefobj and python310.pkgs.seafobj would be the same.
