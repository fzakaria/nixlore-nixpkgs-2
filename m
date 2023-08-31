From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.paddleocr: init at 2.7.0.1
Date: Thu, 31 Aug 2023 02:41:30 +0000
Message-ID: <251211.rc1311030702@nixpkgs.nixlore.dev>
In-Reply-To: <251211.patch.61947dc211f0@nixpkgs.nixlore.dev>
References: <251211@nixpkgs.nixlore.dev> <251211.patch.61947dc211f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251211#discussion_r1311030702
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    description = "Multilingual OCR toolkits based on PaddlePaddle";
> +    longDescription = ''
> +      PaddleOCR aims to create multilingual, awesome, leading, and practical OCR
> +      tools that help users train better models and apply them into practice.
> +    '';
> +    changelog = "https://github.com/PaddlePaddle/PaddleOCR/releases/tag/v${version}";
> +    maintainers = with maintainers; [ happysalada ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];

Is this a paddlepaddle limitation or a paddleocr limitation?
