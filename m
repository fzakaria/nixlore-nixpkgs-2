From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.speechbrain: init at 0.5.14
Date: Thu, 13 Jul 2023 21:16:34 +0000
Message-ID: <243290.rc1263061921@nixpkgs.nixlore.dev>
In-Reply-To: <243290.rc1263050312@nixpkgs.nixlore.dev>
References: <243290@nixpkgs.nixlore.dev> <243290.rc1263050312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243290#discussion_r1263061921
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speechbrain/default.nix b/pkgs/development/python-modules/speechbrain/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    huggingface-hub
> +    hyperpyyaml
> +    joblib
> +    numpy
> +    packaging
> +    sentencepiece
> +    scipy
> +    torchaudio

It didn't complain about it being missing. Actually I think that it is thanks to `torchaudio` carrying it.
I added it explicitly though.
