From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Fri, 25 Aug 2023 23:39:04 +0000
Message-ID: <242698.rc1306216831@nixpkgs.nixlore.dev>
In-Reply-To: <242698.rc1305782033@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev> <242698.rc1305782033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#discussion_r1306216831
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -58,28 +59,24 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "BespokeSynth";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-PN0Q6/gI1PeMaF/8EZFGJdLR8JVHQZfWunAhOIQxkHw=";
> +    rev = "71134ce432dd15ae773cd49ac7c6e436d37e8a46";
> +    hash = "sha256-pEifqbzJYI0EnGRQL0a0hzNkUw4+ZE6mrMGUVngzTZY=";

Okay! When I get the chance, I'll update the version to `unstable-2023-08-17` and the commit hash to [`c6b141`](https://github.com/BespokeSynth/BespokeSynth/commit/c6b1410afefc8b0b9aeb4aa11ad5c32651879c9f) (slightly behind `main`). I think that's a good stable stopping place because most things added after it are features.
Does this sound good?
