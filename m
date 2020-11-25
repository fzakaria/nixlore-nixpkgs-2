From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn: init at 4.0.5749
Date: Wed, 25 Nov 2020 19:41:54 +0000
Message-ID: <100531.rc530605543@nixpkgs.nixlore.dev>
In-Reply-To: <100531.patch.e166eb60cd86@nixpkgs.nixlore.dev>
References: <100531@nixpkgs.nixlore.dev> <100531.patch.e166eb60cd86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100531#discussion_r530605543
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pawn/default.nix b/pkgs/development/compilers/pawn/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    longDescription = ''
> +      Pawn is a simple, typeless, 32-bit extension language with a C-like syntax.
> +      The Pawn compiler outputs P-code (or bytecode) that subsequently runs on an
> +      abstract machine. Execution speed, stability, simplicity and a small footprint
> +      were essential design criterions for both the language and the abstract
> +      machine.
> +    '';
> +    homepage = https://www.compuphase.com/pawn/pawn.htm;

Put double quotes in the HTTP link strings.
