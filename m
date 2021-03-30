From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crypto-org-wallet: init at version 0.1.1
Date: Tue, 30 Mar 2021 15:14:41 +0000
Message-ID: <117497.rc604192580@nixpkgs.nixlore.dev>
In-Reply-To: <117497.patch.e59ca2a6bbd6@nixpkgs.nixlore.dev>
References: <117497@nixpkgs.nixlore.dev> <117497.patch.e59ca2a6bbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117497#discussion_r604192580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/crypto-org-wallet.nix b/pkgs/applications/blockchains/crypto-org-wallet.nix
> @@ -0,0 +1,34 @@
> [...]
> +let
> +  pname = "chain-desktop-wallet";
> +  version = "0.1.1";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url =
> +      "https://github.com/crypto-com/${pname}/releases/download/v${version}/${name}-x86_64.AppImage";

```suggestion
    url = "https://github.com/crypto-com/${pname}/releases/download/v${version}/${name}-x86_64.AppImage";
```
