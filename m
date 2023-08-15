From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 15:25:37 +0000
Message-ID: <249297.rc1294774855@nixpkgs.nixlore.dev>
In-Reply-To: <249297.patch.453b604d4b99@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.patch.453b604d4b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294774855
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  pname = "paddleocr";
> +  version = "2.7.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "PaddlePaddle";
> +    repo = "PaddleOCR";
> +    rev = "df54a7b4223c64a8480380f618fe95de3b8cf73b";
> +    sha256 = "H8sBu6+ApquJy/Kr56cYuAuBEz3cDTPh1QutfyzDnG4=";

```suggestion
    hash = "sha256-H8sBu6+ApquJy/Kr56cYuAuBEz3cDTPh1QutfyzDnG4=";
```
