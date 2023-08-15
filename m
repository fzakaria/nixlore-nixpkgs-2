From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 15:38:15 +0000
Message-ID: <249297.rc1294791375@nixpkgs.nixlore.dev>
In-Reply-To: <249297.patch.072a50540546@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.patch.072a50540546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294791375
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdf2docx/default.nix b/pkgs/development/python-modules/pdf2docx/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    numpy
> +    opencv4
> +    python-docx
> +  ];
> +
> +  meta = with lib; {
> +    description = "Convert PDF to DOCX";
> +    homepage = "https://github.com/dothinking/pdf2docx";

Would you please add meta.changelog?
https://github.com/dothinking/pdf2docx/releases/tag/${src.rev}
