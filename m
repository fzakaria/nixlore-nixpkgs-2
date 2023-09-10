From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Sun, 10 Sep 2023 10:39:54 +0000
Message-ID: <244062.rc1320743375@nixpkgs.nixlore.dev>
In-Reply-To: <244062.rc1320742893@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.rc1320742893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1320743375
X-GitHub-Login: zebreus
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

As far as I remember yes, but I am not 100% sure. I will try if it works without them.
