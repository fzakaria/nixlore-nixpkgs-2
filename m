From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.speechbrain: init at 0.5.14
Date: Sun, 16 Jul 2023 13:39:33 +0000
Message-ID: <243290.rc1264686730@nixpkgs.nixlore.dev>
In-Reply-To: <243290.rc1263050312@nixpkgs.nixlore.dev>
References: <243290@nixpkgs.nixlore.dev> <243290.rc1263050312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243290#discussion_r1264686730
X-GitHub-Login: SuperSandro2000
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

Please don't rely on other dependencies bringing in required dependencies. This will cause failures when other dependencies change their dependencies.
