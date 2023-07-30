From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs29: 29.1-rc1 -> 29.1
Date: Sun, 30 Jul 2023 11:18:26 +0000
Message-ID: <246169.rc1278551800@nixpkgs.nixlore.dev>
In-Reply-To: <246169.patch.20edd330dff6@nixpkgs.nixlore.dev>
References: <246169@nixpkgs.nixlore.dev> <246169.patch.20edd330dff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246169#discussion_r1278551800
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -50,12 +50,12 @@ in
> [...]
> +    version = "29.1";
>      variant = "mainline";
>      src = fetchFromSavannah {
>        repo = "emacs";
> -      rev = "29.1-rc1";
> -      hash = "sha256-p0lBSKsHrFwYTqO5UVIF/PgiqwdhYQE4oUVcPtd+gsU=";
> +      rev = "29.1";
> +      hash = "1k6jkyyb9g0dsd4nf93hdf9d6nq7a0sqz26q6ls42c04zi7v9319";

`nix hash to-sri --type sha256 1k6jkyyb9g0dsd4nf93hdf9d6nq7a0sqz26q6ls42c04zi7v9319`
`sha256-KYy0T/wEMEE0NdiIjzVQB1vTkmtwJGdJ0w28tLyf0sw=`
