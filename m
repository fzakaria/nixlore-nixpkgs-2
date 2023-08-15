From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse: 3.1.1 -> 4.1.0; add meta.mainProgram and other fixes
Date: Tue, 15 Aug 2023 19:19:38 +0000
Message-ID: <249245.rc1295015585@nixpkgs.nixlore.dev>
In-Reply-To: <249245.patch.0a5c7c46a8be@nixpkgs.nixlore.dev>
References: <249245@nixpkgs.nixlore.dev> <249245.patch.0a5c7c46a8be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249245#discussion_r1295015585
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/muse/default.nix b/pkgs/applications/audio/muse/default.nix
> @@ -1,33 +1,68 @@
> [...]
> +, qtsvg
> +, rtaudio
> +, rubberband
> +, sord
> +, serd
>  }:
>  
>  stdenv.mkDerivation rec {

Can we switch to [the `finalAttrs` / "passing a function instead of recursive set" pattern](https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes)?
