From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscriptenStdenv: create writable cache directory
Date: Mon, 16 May 2022 14:44:56 +0000
Message-ID: <172207.rc873816995@nixpkgs.nixlore.dev>
In-Reply-To: <172207.rc873266911@nixpkgs.nixlore.dev>
References: <172207@nixpkgs.nixlore.dev> <172207.rc873266911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172207#discussion_r873816995
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/em-modules/generic/default.nix b/pkgs/development/em-modules/generic/default.nix
> @@ -1,4 +1,4 @@
> -{ pkgs, lib, emscripten, python2 }:
> +{ pkgs, lib, emscripten, python }:

Many apologies, I did not know that! Force-pushed to replace with python3. Build still works for me for the three non-broken packages.
