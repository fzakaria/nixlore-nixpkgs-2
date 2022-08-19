From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4c: init at 1.2.2.1
Date: Fri, 19 Aug 2022 17:31:55 +0000
Message-ID: <167999.rc950423545@nixpkgs.nixlore.dev>
In-Reply-To: <167999.rc950035169@nixpkgs.nixlore.dev>
References: <167999@nixpkgs.nixlore.dev> <167999.rc950035169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167999#discussion_r950423545
X-GitHub-Login: SuperSandro2000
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

I think protobuf is not that easy because it can be used as a cli and library but I didn't double check that for this program.
