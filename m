From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vapoursynth: Add to pythonPackages
Date: Fri, 03 Jun 2022 18:49:49 +0000
Message-ID: <175770.rc889244909@nixpkgs.nixlore.dev>
In-Reply-To: <175770.patch.36431ec1c5df@nixpkgs.nixlore.dev>
References: <175770@nixpkgs.nixlore.dev> <175770.patch.36431ec1c5df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175770#discussion_r889244909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vapoursynth/default.nix b/pkgs/development/python-modules/vapoursynth/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  # Windows using AviSynth, and use vapoursynth without any
> +  # additional bindings for loading videos of different formats.
> +  # This presents another reason keeping vapoursynth
> +  # without its python bindings might be beneficial.
> +  inherit (vapoursynth) src version;
> +  buildInputs = [
> +    vapoursynth
> +    cython

cython goes to nativeBuildInputs.
