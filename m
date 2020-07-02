From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whirlpool-gui: init at 0.10.1
Date: Thu, 02 Jul 2020 13:39:28 +0000
Message-ID: <92009.rc449008765@nixpkgs.nixlore.dev>
In-Reply-To: <92009.patch.89c5275baf3e@nixpkgs.nixlore.dev>
References: <92009@nixpkgs.nixlore.dev> <92009.patch.89c5275baf3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92009#discussion_r449008765
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/whirlpool-gui/default.nix b/pkgs/applications/blockchains/whirlpool-gui/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  passthru.prefetchYarnCache = stdenv.lib.overrideDerivation yarnCache (d: {
> +    outputHash = stdenv.lib.fakeSha256;
> +  });
> +
> +  meta = {
> +    description = "Desktop GUI for Whirlpool by Samourai-Wallet";
> +    homepage = https://www.samouraiwallet.com/whirlpool;

```suggestion
    homepage = "https://www.samouraiwallet.com/whirlpool";
```
Just cosmetic.
