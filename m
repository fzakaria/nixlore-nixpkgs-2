From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sun, 30 May 2021 14:17:19 +0000
Message-ID: <123896.rc642083145@nixpkgs.nixlore.dev>
In-Reply-To: <123896.patch.87ef832e49f9@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.patch.87ef832e49f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r642083145
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
> @@ -0,0 +1,243 @@
> [...]
> +        ${pkgs.replace-secret}/bin/replace-secret '@PANTALAIMON_PASSWORD@' '${cfg.pantalaimon.passwordFile}' ${cfg.dataPath}/config/default.yaml
> +      ''}
> +    ''
> +  );
> +in
> +{
> +  options.services.mjolnir = {
> +    enable = mkEnableOption "mjolnir";

```suggestion
    enable = mkEnableOption "Mjolnir, a moderation tool for Matrix";
```
