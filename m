From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: migrate to torch source builds; torchaudio: init at 0.13.0
Date: Sun, 27 Nov 2022 13:07:27 +0000
Message-ID: <203136.rc1032928776@nixpkgs.nixlore.dev>
In-Reply-To: <203136.rc1032928196@nixpkgs.nixlore.dev>
References: <203136@nixpkgs.nixlore.dev> <203136.rc1032928196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203136#discussion_r1032928776
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/kaldi/default.nix b/pkgs/tools/audio/kaldi/default.nix
> @@ -34,6 +34,11 @@ stdenv.mkDerivation {
>      sha256 = "sha256-R8CrY7cwU5XfeGEgeFuZ0ApsEcEmWN/lrZaCjz85tyk=";
>    };
>  
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];

Already rebased locally.
