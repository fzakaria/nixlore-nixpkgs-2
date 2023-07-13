From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: init at 3.0.2
Date: Thu, 13 Jul 2023 12:41:29 +0000
Message-ID: <243027.rc1262502476@nixpkgs.nixlore.dev>
In-Reply-To: <243027.patch.0c38ea414063@nixpkgs.nixlore.dev>
References: <243027@nixpkgs.nixlore.dev> <243027.patch.0c38ea414063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243027#discussion_r1262502476
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nodehun/default.nix b/pkgs/development/tools/nodehun/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  postInstallCheck = ''
> +    # Smoke check: require() works
> +    export NODE_PATH=$out/lib/node_modules
> +    echo 'require("nodehun")' | ${nodejs}/bin/node -
> +  '';
> +
> +  meta = with lib; {
> +    description = "The Hunspell binding for NodeJS that exposes as much of Hunspell as possible and also adds new features.";

```suggestion
    description = "The Hunspell binding for NodeJS that exposes as much of Hunspell as possible and also adds new features";
```
nit: Please remove the trailing period.
