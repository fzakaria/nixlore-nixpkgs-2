From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Tue, 29 Mar 2022 13:08:08 +0000
Message-ID: <160246.rc837453624@nixpkgs.nixlore.dev>
In-Reply-To: <160246.rc837448647@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.rc837448647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r837453624
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/droidmote/default.nix b/pkgs/tools/inputmethods/droidmote/default.nix
> @@ -0,0 +1,51 @@
> +{ lib, stdenv, fetchurl }:
> +
> +let
> +  srcs = {
> +    x86_64-linux = fetchurl {
> +      url = "https://videomap.it/script/dms-ubuntu-x64";

If upstream doesn't offer a versioned URL please use https://web.archive.org with a specific date so we ensure it will never change.
