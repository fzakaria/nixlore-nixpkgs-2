From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Tue, 29 Mar 2022 13:03:18 +0000
Message-ID: <160246.rc837448647@nixpkgs.nixlore.dev>
In-Reply-To: <160246.patch.ad605efb5fbd@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.patch.ad605efb5fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r837448647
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

I really don't like those unversioned URLs. If this package is updated this derivation will stop working.

Can we have a versioned one instead 🤔 ?
