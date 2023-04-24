From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: fix ledger devices support
Date: Mon, 24 Apr 2023 09:36:20 +0000
Message-ID: <227894.rc1175029959@nixpkgs.nixlore.dev>
In-Reply-To: <227894.patch.51b96d8e85a2@nixpkgs.nixlore.dev>
References: <227894@nixpkgs.nixlore.dev> <227894.patch.51b96d8e85a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227894#discussion_r1175029959
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ledgercomm/default.nix b/pkgs/development/python-modules/ledgercomm/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pythonImportsCheck = [
> +    "ledgercomm"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python library to send and receive APDU through HID or TCP socket. It can be used with a Ledger Nano S/X or with the Speculos emulator.";
> +    homepage = "https://github.com/LedgerHQ/ledgercomm";
> +    icense = licenses.mit;

fix typo:

```suggestion
    license = licenses.mit;
```
