From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codon: init at 0.15.5
Date: Thu, 13 Apr 2023 08:02:59 +0000
Message-ID: <224257.rc1165154349@nixpkgs.nixlore.dev>
In-Reply-To: <224257.rc1155193265@nixpkgs.nixlore.dev>
References: <224257@nixpkgs.nixlore.dev> <224257.rc1155193265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224257#discussion_r1165154349
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +          "-DLLVM_TARGETS_TO_BUILD=all"
> +          "-DLLVM_USE_LINKER=lld"
> +          "-S ../llvm"
> +        )
> +      '';
> +
> +      cmakeFlags = [
> +      ];

Eh, I guess. Anyway, changed to `cmakeFlags` since it doesn't matter.
