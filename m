From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giada: 0.16.4 -> unstable-2021-09-24
Date: Tue, 05 Oct 2021 17:11:15 +0000
Message-ID: <140628.rc722445743@nixpkgs.nixlore.dev>
In-Reply-To: <140628.patch.e1aed21464ca@nixpkgs.nixlore.dev>
References: <140628@nixpkgs.nixlore.dev> <140628.patch.e1aed21464ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140628#discussion_r722445743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
> @@ -14,26 +16,38 @@
> [...]
> +, libvorbis
> +, libopus
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "giada";
> -  version = "0.16.4";
> +  version = "0.18.2";

This needs to be in the unstable format.
