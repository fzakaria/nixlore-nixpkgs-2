From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.13.1 -> 0.14.0
Date: Fri, 11 Jun 2021 08:30:11 +0000
Message-ID: <125655.rc649793351@nixpkgs.nixlore.dev>
In-Reply-To: <125655.patch.60fd40902adf@nixpkgs.nixlore.dev>
References: <125655@nixpkgs.nixlore.dev> <125655.patch.60fd40902adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125655#discussion_r649793351
X-GitHub-Login: SuperSandro2000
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

```suggestion
, pkg-config
, openssl
, protobuf
, rdkafka
, oniguruma
, zstd
```
