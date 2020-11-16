From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_10: rewrite
Date: Mon, 16 Nov 2020 11:09:44 +0000
Message-ID: <103783.rc524134052@nixpkgs.nixlore.dev>
In-Reply-To: <103783.patch.ba9d95ca8f5d@nixpkgs.nixlore.dev>
References: <103783@nixpkgs.nixlore.dev> <103783.patch.ba9d95ca8f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103783#discussion_r524134052
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -1,9 +1,209 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "High-level performance-oriented dynamical language for technical computing";
> +    homepage = "https://julialang.org/";
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = with stdenv.lib.maintainers; [ raskin rob garrison ];
> +    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];

Adding `aarch64-linux` also requires a change in `meta.platforms`
