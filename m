From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owmods-cli: init at 0.10.0
Date: Sat, 29 Jul 2023 19:33:28 +0000
Message-ID: <226771.rc1278375656@nixpkgs.nixlore.dev>
In-Reply-To: <226771.rc1278358465@nixpkgs.nixlore.dev>
References: <226771@nixpkgs.nixlore.dev> <226771.rc1278358465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226771#discussion_r1278375656
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/owmods-cli/default.nix b/pkgs/applications/misc/owmods-cli/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    installShellFiles
> +  ];
> +
> +  buildInputs = [
> +    zstd
> +  ] ++ lib.optionals stdenv.isLinux [
> +    openssl
> +  ] ++ lib.optionals.stdenv.isDarwin [

Oops, should be fixed now!
