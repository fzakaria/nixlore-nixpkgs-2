From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coinmetrics-api-client: 2023.2.23.0 -> 2023.5.2.20
Date: Tue, 02 May 2023 20:32:46 +0000
Message-ID: <223448.rc1183023503@nixpkgs.nixlore.dev>
In-Reply-To: <223448.patch.8516f1e9ab79@nixpkgs.nixlore.dev>
References: <223448@nixpkgs.nixlore.dev> <223448.patch.8516f1e9ab79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223448#discussion_r1183023503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coinmetrics-api-client/default.nix b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
> @@ -38,18 +46,27 @@ buildPythonPackage rec {
>    ];
>  
>    nativeCheckInputs = [
> +    mypy

We don't really want to run linting tools in checkPhase
