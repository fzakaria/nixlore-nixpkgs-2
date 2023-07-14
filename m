From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soft-serve: init
Date: Fri, 14 Jul 2023 16:13:25 +0000
Message-ID: <242467.rc1263906910@nixpkgs.nixlore.dev>
In-Reply-To: <242467.rc1262973968@nixpkgs.nixlore.dev>
References: <242467@nixpkgs.nixlore.dev> <242467.rc1262973968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242467#discussion_r1263906910
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/soft-serve.nix b/nixos/tests/soft-serve.nix
> @@ -0,0 +1,103 @@
> +{ system ? builtins.currentSystem
> +, config ? { }
> +, pkgs ? import ../.. { inherit system config; }
> +, ...
> +}:

What is the new syntax, and where is it described? Maybe I missed that part in the documentation?
