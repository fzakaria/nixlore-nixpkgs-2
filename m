From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Tue, 25 Jul 2023 09:14:13 +0000
Message-ID: <241989.rc1273243380@nixpkgs.nixlore.dev>
In-Reply-To: <241989.r1545000630@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev> <241989.r1545000630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#discussion_r1273243380
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jackass/default.nix b/pkgs/applications/audio/jackass/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  # equal to vst-sdk in ../oxefmsynth/default.nix
> +  vst-sdk = stdenv.mkDerivation rec {
> +    name = "vstsdk3610_11_06_2018_build_37";
> +    src = fetchzip {
> +      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
> +      sha256 = "0da16iwac590wphz2sm5afrfj42jrsnkr1bxcy93lj7a369ildkj";
> +    };
> +    installPhase = ''

Missing phases.
