From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Mon, 25 Sep 2023 21:08:25 +0000
Message-ID: <252047.rc1336390942@nixpkgs.nixlore.dev>
In-Reply-To: <252047.rc1335253187@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.rc1335253187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1336390942
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -61,18 +62,15 @@ let
> [...]
> -    offlineCache = fetchYarnDeps {
> -      inherit yarnLock;
> -      hash = "sha256-v05Up6VMlYlvgUYQVYo+YfpcsMohliNfMgyjq6QymCI=";
> -    };
> +  quartoSrc = fetchFromGitHub {
> +    owner = "quarto-dev";
> +    repo = "quarto";
> +    rev = "a92906bbd004e3d8abc39b5f59346ca2a091d1e8";

Because there are only 2 release branches, and the later one is mountain-hydrangea. They don't have one for "Elsbeth Geranium"
