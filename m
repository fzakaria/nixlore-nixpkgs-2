From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 15:35:43 +0000
Message-ID: <249297.rc1294787718@nixpkgs.nixlore.dev>
In-Reply-To: <249297.patch.072a50540546@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.patch.072a50540546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294787718
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdf2docx/default.nix b/pkgs/development/python-modules/pdf2docx/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pdf2docx";
> +  version = "0.5.6";
> +  src = fetchFromGitHub {
> +    owner = "dothinking";
> +    repo = "pdf2docx";
> +    rev = "d792b312c18870bad8c16f7cbac3e48dd4683abc";
> +    sha256 = "mJo7++JF/NEPI4/g/+8+UpXAR/pPgmr2Mlaaj79kRNQ=";

```suggestion
    hash = "sha256-mJo7++JF/NEPI4/g/+8+UpXAR/pPgmr2Mlaaj79kRNQ=";
```
