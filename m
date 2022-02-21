From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] [RFT] nixos/pipewire: default to wireplumber
Date: Mon, 21 Feb 2022 07:43:42 +0000
Message-ID: <159546.rc810848034@nixpkgs.nixlore.dev>
In-Reply-To: <159546.rc810837225@nixpkgs.nixlore.dev>
References: <159546@nixpkgs.nixlore.dev> <159546.rc810837225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159546#discussion_r810848034
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
> @@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
>      "-Delogind=disabled"
>      "-Ddoc=${mesonEnableFeature enableDocs}"
>      "-Dintrospection=${mesonEnableFeature enableGI}"
> +    "-Dsystemd-system-service=true"

Then just disregard my suggestion 🙂
