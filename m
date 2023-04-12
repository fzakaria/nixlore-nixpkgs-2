From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.invoicegenerator: init at 1.1.0
Date: Wed, 12 Apr 2023 14:49:57 +0000
Message-ID: <225872.rc1164252042@nixpkgs.nixlore.dev>
In-Reply-To: <225872.patch.a53e3d508104@nixpkgs.nixlore.dev>
References: <225872@nixpkgs.nixlore.dev> <225872.patch.a53e3d508104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225872#discussion_r1164252042
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/invoicegenerator/default.nix b/pkgs/development/python-modules/invoicegenerator/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [
> +    "InvoiceGenerator"
> +  ];
> +
> +  meta = with lib; {
> +    description = "This is library to generate a simple invoices.";

```suggestion
    description = "A library to generate a simple invoices";
```
