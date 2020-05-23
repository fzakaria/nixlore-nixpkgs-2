From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Move all wrappings to a single wrapper Nix function
Date: Sat, 23 May 2020 22:26:05 +0000
Message-ID: <88620.rc429582905@nixpkgs.nixlore.dev>
In-Reply-To: <88620.rc429582815@nixpkgs.nixlore.dev>
References: <88620@nixpkgs.nixlore.dev> <88620.rc429582815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88620#discussion_r429582905
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/wrapper.nix b/pkgs/applications/video/mpv/wrapper.nix
> @@ -1,14 +1,84 @@
> -{ stdenv, symlinkJoin, makeWrapper, mpv, scripts ? [] }:
> +# Arguments that this derivation gets when it is created with `callPackage`
> +{ stdenv
> +, lib
> +, symlinkJoin
> +, makeWrapper
> +, mpv

Fixed in last push.
