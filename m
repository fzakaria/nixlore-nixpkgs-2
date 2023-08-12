From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemacrawler: init at 16.20.4
Date: Sat, 12 Aug 2023 04:50:11 +0000
Message-ID: <247912.rc1292066185@nixpkgs.nixlore.dev>
In-Reply-To: <247912@nixpkgs.nixlore.dev>
References: <247912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247912#discussion_r1292066185
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/schemacrawler-bin/default.nix b/pkgs/development/tools/schemacrawler-bin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "schemacrawler-bin";
> +  version = "16.20.4";
> +  src = fetchurl {
> +    url = "https://github.com/schemacrawler/SchemaCrawler/releases/download/v${version}/schemacrawler-${version}-bin.zip";
> +    sha256 = "sha256-YozWe3JMCG+NtGZlDp2zSIV7oWaKaep0zs5Lfr/CSWU=";

```suggestion
    hash = "sha256-YozWe3JMCG+NtGZlDp2zSIV7oWaKaep0zs5Lfr/CSWU=";
```
