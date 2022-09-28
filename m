From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bladebit: init at 1.2.4
Date: Wed, 28 Sep 2022 22:43:49 +0000
Message-ID: <193203.rc982919560@nixpkgs.nixlore.dev>
In-Reply-To: <193203.patch.5a04dae93435@nixpkgs.nixlore.dev>
References: <193203@nixpkgs.nixlore.dev> <193203.patch.5a04dae93435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193203#discussion_r982919560
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bladebit/default.nix b/pkgs/applications/blockchains/bladebit/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    install -D -m 755 bladebit $out/bin/bladebit
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Chia-Network/bladebit";
> +    description = "Fast Chia (XCH) RAM-only k32-only Plotter ";

```suggestion
    description = "Fast Chia (XCH) RAM-only k32-only Plotter";
```
