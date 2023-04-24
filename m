From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: fix ledger devices support
Date: Mon, 24 Apr 2023 09:32:07 +0000
Message-ID: <227894.rc1175025242@nixpkgs.nixlore.dev>
In-Reply-To: <227894.r1397557591@nixpkgs.nixlore.dev>
References: <227894@nixpkgs.nixlore.dev> <227894.r1397557591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227894#discussion_r1175025242
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ledger_bitcoin/default.nix b/pkgs/development/python-modules/ledger_bitcoin/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pythonImportsCheck = [
> +    "ledger_bitcoin"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Client library for Ledger Bitcoin application.";
> +    homepage = "https://github.com/LedgerHQ/app-bitcoin-new/tree/develop/bitcoin_client/ledger_bitcoin";
> +    icense = licenses.asl20;

please fix typo

```suggestion
    license = licenses.asl20;
```
