From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Mon, 11 Sep 2023 00:52:21 +0000
Message-ID: <244062.rc1320901706@nixpkgs.nixlore.dev>
In-Reply-To: <244062.rc1320742893@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.rc1320742893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1320901706
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bambu/default.nix b/pkgs/development/compilers/bambu/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +    verilog
> +    verilator
> +  ];
> +
> +
> +  buildInputs = [
> +    boost
> +    boost.dev

buildInputs already chooses `.dev` so they are not necessary.
