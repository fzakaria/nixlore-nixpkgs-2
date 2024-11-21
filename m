From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Thu, 21 Nov 2024 21:12:29 +0000
Message-ID: <237540.rc1852913707@nixpkgs.nixlore.dev>
In-Reply-To: <237540.patch.8bddbe02c523@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.patch.8bddbe02c523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1852913707
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker/package.nix b/pkgs/by-name/pr/prism-model-checker/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    Icon=prism-model-checker
> +    Terminal=false
> +    Categories=Science;Math
> +    Comment=Probabalistic Symbolic Model Checker
> +    Name=XPrism
> +    Version=${prism-model-checker-unwrapped.version}
> +    Exec=xprism
> +  '';

Use `makeDesktopItem` instead
