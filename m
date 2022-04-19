From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goku: 0.3.6 -> 0.3.11
Date: Tue, 19 Apr 2022 10:30:25 +0000
Message-ID: <122240.rc852881630@nixpkgs.nixlore.dev>
In-Reply-To: <122240.rc683502575@nixpkgs.nixlore.dev>
References: <122240@nixpkgs.nixlore.dev> <122240.rc683502575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122240#discussion_r852881630
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/goku/default.nix b/pkgs/os-specific/darwin/goku/default.nix
> @@ -1,29 +1,54 @@
> -{lib, stdenv, fetchurl }:
> +{ lib, stdenv, pkgs, fetchFromGitHub, graalvm, clojure, joker,
> +  watchexec, runtimeShell, Foundation, zlib }:

fixed
