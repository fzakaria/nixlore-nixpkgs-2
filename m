From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: fix x86_64 hash
Date: Mon, 19 Jun 2023 19:24:19 +0000
Message-ID: <238606.rc1234392907@nixpkgs.nixlore.dev>
In-Reply-To: <238606.patch.764226d0590a@nixpkgs.nixlore.dev>
References: <238606@nixpkgs.nixlore.dev> <238606.patch.764226d0590a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238606#discussion_r1234392907
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -83,7 +83,7 @@ let
>          else
>            fetchurl {
>              url = "https://www.mrc-lmb.cam.ac.uk/mosflm/mosflm/ver${builtins.replaceStrings [ "." ] [ "" ] version}/pre-built/mosflm-linux-64-noX11.zip";
> -            sha256 = "1rqh3nprxfmnyihllw31nb8i3wfhybmsic6y7z6wn4rafyv3w4fk";
> +            sha256 = "1f2qins5kaz5v6mkaclncqpirx3mlz177ywm13py9p6s9mk99g32";

Is it possible to replace `sha256` with `hash` ?
