From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-3: v35 -> v39
Date: Mon, 10 Jul 2023 15:02:29 +0000
Message-ID: <242131.rc1258403731@nixpkgs.nixlore.dev>
In-Reply-To: <242131.rc1257990130@nixpkgs.nixlore.dev>
References: <242131@nixpkgs.nixlore.dev> <242131.rc1257990130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242131#discussion_r1258403731
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns-3/default.nix b/pkgs/development/libraries/science/networking/ns-3/default.nix
> @@ -1,77 +1,109 @@
> [...]
> -# for binding generation
> +, libxml2
> +, sqlite
> +, dpdk
> +, openssl
> +, gsl
> +, libnl
> +, sphinx

fixed
