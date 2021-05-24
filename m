From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 16:03:32 +0000
Message-ID: <124181.rc638077634@nixpkgs.nixlore.dev>
In-Reply-To: <124181.rc637811104@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.rc637811104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r638077634
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrplay/default.nix b/pkgs/applications/radio/sdrplay/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, lib, fetchurl, autoPatchelfHook, libudev }:
> +let
> +  arch = if stdenv.isx86_64  then "x86_64"
> +    else if stdenv.isi686    then "i686"
> +    else throw "unsupported architecture";
> +in

Done.
