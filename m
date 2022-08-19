From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4c: init at 1.2.2.1
Date: Fri, 19 Aug 2022 14:26:00 +0000
Message-ID: <167999.rc950247950@nixpkgs.nixlore.dev>
In-Reply-To: <167999.rc950035169@nixpkgs.nixlore.dev>
References: <167999@nixpkgs.nixlore.dev> <167999.rc950035169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167999#discussion_r950247950
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/p4c/default.nix b/pkgs/development/compilers/p4c/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  ] ++ lib.optional enableBPF libbpf;
> +
> +  buildInputs = [
> +    boehmgc
> +    boost
> +    gmp
> +  ]
> +  ++ lib.optional enableDocumentation [ doxygen graphviz ]

Let me try.
