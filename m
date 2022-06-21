From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Tue, 21 Jun 2022 00:15:40 +0000
Message-ID: <178258.rc902061658@nixpkgs.nixlore.dev>
In-Reply-To: <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r902061658
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nativeBuildInputs = [ cmake git cacert llvmPackages_14.clang ];
> +  buildInputs = [ boost179 fmt_8 libarchive libgit2 lz4 openssl spdlog ];
> +
> +  meta = with lib; {
> +    description = "Package manager for C++";
> +    homepage = "https://github.com/poacpm/poac";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ken-matsui ];

```suggestion
    homepage = "https://poac.pm/";
    description = "Package manager for C++";
    license = licenses.asl20;
    maintainers = with maintainers; [ ken-matsui ];
    platforms = platforms.unix;
```

If there is another homepage besides github, use it.

Optionally you can add a `longDescription`.
