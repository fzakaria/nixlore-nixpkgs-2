From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Thu, 21 Nov 2024 21:12:16 +0000
Message-ID: <237540.rc1852913466@nixpkgs.nixlore.dev>
In-Reply-To: <237540.r2452750543@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.r2452750543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1852913466
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix b/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  meta = {
> +    description = "Probabalistic Symbolic Model Checker";
> +
> +    homepage = "https://www.prismmodelchecker.org";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = [ lib.maintainers.astrobeastie ];
> +    platforms = lib.platforms.unix;
> +  };

Missing `mainProgram`?
