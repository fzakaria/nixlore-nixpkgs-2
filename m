From: "psentee" <psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.29 -> 0.30
Date: Wed, 07 Jun 2023 21:36:38 +0000
Message-ID: <236494.rc1222201339@nixpkgs.nixlore.dev>
In-Reply-To: <236494.rc1222141144@nixpkgs.nixlore.dev>
References: <236494@nixpkgs.nixlore.dev> <236494.rc1222141144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236494#discussion_r1222201339
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -1,25 +1,25 @@
> [...]
> -, verilog
> -, zlib
> -, yosys
> -, yosys-bluespec
> -, yosys-ghdl
> -, yosys-symbiflow
> +{
> +  stdenv,

I forgot about my editor's autoformat-on-save, reverted
