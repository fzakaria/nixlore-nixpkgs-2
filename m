From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] integrity-scrub: init at 0.6.5
Date: Mon, 17 Feb 2025 07:35:23 +0000
Message-ID: <152517.rc1957744302@nixpkgs.nixlore.dev>
In-Reply-To: <152517.patch.7265adea9902@nixpkgs.nixlore.dev>
References: <152517@nixpkgs.nixlore.dev> <152517.patch.7265adea9902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152517#discussion_r1957744302
X-GitHub-Login: wolfgangwalther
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

The repository doesn't seem to specify this license, it doesn't specify any at all.
