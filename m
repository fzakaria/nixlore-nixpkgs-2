From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bchn: init at 24.0.0
Date: Tue, 29 Oct 2024 22:13:12 +0000
Message-ID: <171360.rc1821593631@nixpkgs.nixlore.dev>
In-Reply-To: <171360.patch.3a8c5954485e@nixpkgs.nixlore.dev>
References: <171360@nixpkgs.nixlore.dev> <171360.patch.3a8c5954485e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171360#discussion_r1821593631
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bchn/default.nix b/pkgs/applications/blockchains/bchn/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "bchn";
> +  version = "24.0.0";
> +  src = fetchFromGitLab {
> +    owner = "bitcoin-cash-node";
> +    repo = "bitcoin-cash-node";
> +    rev = "v${version}";
> +    sha256 = "sha256-5n7hqyyclj3fSaF3RBW1EQ3fO42n5biFSTvBRr3GN5c=";

```suggestion
    hash = "sha256-hpRt+QXLTygzVtr28iRHBowSfxvY3WhOmR1S7ZSQulc=";
```
