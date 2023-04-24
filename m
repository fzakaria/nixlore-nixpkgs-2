From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: fix ledger devices support
Date: Mon, 24 Apr 2023 09:34:07 +0000
Message-ID: <227894.rc1175027543@nixpkgs.nixlore.dev>
In-Reply-To: <227894.patch.51b96d8e85a2@nixpkgs.nixlore.dev>
References: <227894@nixpkgs.nixlore.dev> <227894.patch.51b96d8e85a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227894#discussion_r1175027543
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5426,8 +5426,12 @@ self: super: with self; {
>  
>    ledger_agent = callPackage ../development/python-modules/ledger_agent { };
>  
> +  ledger_bitcoin = callPackage ../development/python-modules/ledger_bitcoin { };

use dash instead of underscore

```suggestion
  ledger-bitcoin = callPackage ../development/python-modules/ledger-bitcoin { };
```
