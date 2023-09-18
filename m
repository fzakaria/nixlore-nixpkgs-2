From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spglib: 2.0.2 -> 2.1.0
Date: Mon, 18 Sep 2023 14:52:02 +0000
Message-ID: <255644.rc1328853436@nixpkgs.nixlore.dev>
In-Reply-To: <255644.patch.23e1d1e4dae9@nixpkgs.nixlore.dev>
References: <255644@nixpkgs.nixlore.dev> <255644.patch.23e1d1e4dae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255644#discussion_r1328853436
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spglib/default.nix b/pkgs/development/libraries/spglib/default.nix
> @@ -1,20 +1,22 @@
> [...]
> +  version = "2.1.0"; # N.B: if you change this, please update: pythonPackages.spglib
>  
>    src = fetchFromGitHub {
>      owner = "spglib";
>      repo = "spglib";
>      rev = "v${version}";
> -    sha256 = "sha256-8Voepj35CMbboL3Dc55Gc4+OLPTTSgqVQuvNcRQsqmU=";
> +    sha256 = "sha256-EL3jkzyurc8fnzk9kAdTaEtLfLlLtmaVDFwChfCDOrQ=";

```suggestion
    hash = "sha256-EL3jkzyurc8fnzk9kAdTaEtLfLlLtmaVDFwChfCDOrQ=";
```
just a small nitpick
