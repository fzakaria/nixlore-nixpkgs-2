From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Mon, 16 Jan 2023 23:31:57 +0000
Message-ID: <205584.rc1071629179@nixpkgs.nixlore.dev>
In-Reply-To: <205584.rc1067608326@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev> <205584.rc1067608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#discussion_r1071629179
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.8-bin.nix b/pkgs/development/compilers/julia/1.8-bin.nix
> @@ -1,5 +1,28 @@
> [...]
> +    # Tests require network access
> +    "Artifacts"
> +    "Downloads"
> +    "LazyArtifacts"
> +    "LibCURL"
> +    "LibGit2"
> +    "Sockets"
> +    "download"

Fixed by backporting JuliaLang/Julia#47914.
