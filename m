From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] integrity-scrub: init at 0.6.5
Date: Mon, 17 Feb 2025 11:46:34 +0000
Message-ID: <152517.rc1958097434@nixpkgs.nixlore.dev>
In-Reply-To: <152517.rc1957744302@nixpkgs.nixlore.dev>
References: <152517@nixpkgs.nixlore.dev> <152517.rc1957744302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152517#discussion_r1958097434
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/integrity-scrub/package.nix b/pkgs/by-name/in/integrity-scrub/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  env.RUSTC_BOOTSTRAP = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/illdefined/integrity-scrub";
> +    description = "Scrub dm-integrity devices";
> +    license = lib.licenses.cc0;

It does specify in the Cargo manifest: <https://github.com/illdefined/integrity-scrub/blob/main/Cargo.toml#L8>

Added it to the README for clarity: <https://github.com/illdefined/integrity-scrub/commit/531cb9f2a6313debf7319641e3a242c1f4f71b0a>
