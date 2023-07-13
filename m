From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.speechbrain: init at 0.5.14
Date: Thu, 13 Jul 2023 21:15:46 +0000
Message-ID: <243290.rc1263061342@nixpkgs.nixlore.dev>
In-Reply-To: <243290.rc1263048791@nixpkgs.nixlore.dev>
References: <243290@nixpkgs.nixlore.dev> <243290.rc1263048791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243290#discussion_r1263061342
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speechbrain/default.nix b/pkgs/development/python-modules/speechbrain/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, torchaudio
> +, tqdm
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "speechbrain";
> +  version = "0.5.14";
> +

I set `format = "pyproject"` but it doesn't seem to complain about `setuptools` not being in `nativeBuildInputs`.
Should I leave it like this or add it nonetheless ?
