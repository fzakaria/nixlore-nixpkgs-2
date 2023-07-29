From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owmods-cli: init at 0.10.0
Date: Sat, 29 Jul 2023 18:44:28 +0000
Message-ID: <226771.rc1278358465@nixpkgs.nixlore.dev>
In-Reply-To: <226771.patch.06e023e4cf8e@nixpkgs.nixlore.dev>
References: <226771@nixpkgs.nixlore.dev> <226771.patch.06e023e4cf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226771#discussion_r1278358465
X-GitHub-Login: drupol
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

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
```
