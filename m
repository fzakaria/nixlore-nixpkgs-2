From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/blockbook-frontend: init
Date: Thu, 25 Jun 2020 15:08:16 +0000
Message-ID: <91497.rc445631130@nixpkgs.nixlore.dev>
In-Reply-To: <91497.patch.de3c56ffd83f@nixpkgs.nixlore.dev>
References: <91497@nixpkgs.nixlore.dev> <91497.patch.de3c56ffd83f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91497#discussion_r445631130
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/blockbook-frontend.nix b/nixos/modules/services/networking/blockbook-frontend.nix
> @@ -0,0 +1,273 @@
> [...]
> +{
> +  # interface
> +
> +  options = {
> +    services.blockbook-frontend = mkOption {
> +      type = types.attrsOf (types.submodule blockbookOpts);
> +      default = {};
> +      description = "Sepcification of one or more blockbook-frontend instances.";

```suggestion
      description = "Specification of one or more blockbook-frontend instances.";
```
