From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.13.1 -> 0.14.0
Date: Fri, 11 Jun 2021 10:03:04 +0000
Message-ID: <125655.rc649855139@nixpkgs.nixlore.dev>
In-Reply-To: <125655.rc649793351@nixpkgs.nixlore.dev>
References: <125655@nixpkgs.nixlore.dev> <125655.rc649793351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125655#discussion_r649855139
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
> @@ -2,42 +2,56 @@
> [...]
>  , pkg-config
> +  # buildInputs
> +, openssl
>  , protobuf
> +, rdkafka
> +, oniguruma
> +, zstd
> +  # darwin buildInputs

You don't like my comments? too much noise?
I'm fine with removing them.
