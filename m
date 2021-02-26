From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ETH2 Validator node support
Date: Fri, 26 Feb 2021 17:54:29 +0000
Message-ID: <106063.rc583816016@nixpkgs.nixlore.dev>
In-Reply-To: <106063.patch.9fda45589735@nixpkgs.nixlore.dev>
References: <106063@nixpkgs.nixlore.dev> <106063.patch.9fda45589735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063#discussion_r583816016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  # Prost build needs this
> +  PROTOC = "${protobuf}/bin/protoc";
> +  PROTOC_INCLUDE = "${protobuf}/include";
> +
> +  cargoSha256 = "0jjc40c8fabbcjp88yyix8b2g8b9rwx8v6h0kgban8hwk92d1yjp";
> +
> +  patches = [ ./0001-Allow-specifying-alternative-url-for-deposit_contrac.patch ./0002-Ignore-tests-that-require-network-access.patch ];

```suggestion
  patches = [
    ./0001-Allow-specifying-alternative-url-for-deposit_contrac.patch
    ./0002-Ignore-tests-that-require-network-access.patch
  ];
```
