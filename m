From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: init julia_10-bin and julia_16-bin
Date: Sun, 16 May 2021 09:27:31 +0000
Message-ID: <123188.rc633067577@nixpkgs.nixlore.dev>
In-Reply-To: <123188.patch.8949ae188a04@nixpkgs.nixlore.dev>
References: <123188@nixpkgs.nixlore.dev> <123188.patch.8949ae188a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123188#discussion_r633067577
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0-bin.nix b/pkgs/development/compilers/julia/1.0-bin.nix
> @@ -0,0 +1,72 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "High-level, high-performance dynamic language for technical computing";
> +    homepage = "https://julialang.org";
> +    # Bundled and linked with various GPL code, although Julia itself is MIT.
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ ninjin ];

Fine with being added. For example, I will be notified when it's time to merge updates…
