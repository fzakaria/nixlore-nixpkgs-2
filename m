From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.prometheus-client: 0.15.0 -> 0.16.0
Date: Mon, 13 Feb 2023 18:15:56 +0000
Message-ID: <215880.rc1104858584@nixpkgs.nixlore.dev>
In-Reply-To: <215880.patch.84de50067508@nixpkgs.nixlore.dev>
References: <215880@nixpkgs.nixlore.dev> <215880.patch.84de50067508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215880#discussion_r1104858584
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
> @@ -16,7 +16,7 @@ buildPythonPackage rec {
>      owner = "prometheus";
>      repo = "client_python";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-LabvQMNiRH4jclMnN0P4M3w25NQasNQEu1HWvRDQQ2o=";
> +    sha256 = "sha256-FYQE0toy5VFKNVadSsxG/5NCRANYJOcVR4bGPrCAxvc=";

Nope, we want `hash`, not the legacy `sha256` here.
