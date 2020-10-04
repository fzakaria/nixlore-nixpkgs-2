From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Julia: reinit at latest
Date: Sun, 04 Oct 2020 22:35:28 +0000
Message-ID: <98043.rc499296090@nixpkgs.nixlore.dev>
In-Reply-To: <98043.patch.868324724260@nixpkgs.nixlore.dev>
References: <98043@nixpkgs.nixlore.dev> <98043.patch.868324724260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98043#discussion_r499296090
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
> @@ -0,0 +1,237 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "JuliaLang";
> +      repo = "libuv";
> +      # Taken from https://github.com/JuliaLang/julia/blob/v1.5.2/deps/libuv.version
> +      rev = version;
> +      sha256 = "040l7f1hk7xyza11sry5cj4fhw05na949865axqqhxnifdvnmfji";
> +    };
> +    # Tests fail with this branch

Is there an upstream issue for this?
