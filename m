From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plantuml-server 1.2021.12 -> 1.2022.2
Date: Thu, 10 Mar 2022 23:26:57 +0000
Message-ID: <163431.rc824262598@nixpkgs.nixlore.dev>
In-Reply-To: <163431.patch.4ea5398d20cf@nixpkgs.nixlore.dev>
References: <163431@nixpkgs.nixlore.dev> <163431.patch.4ea5398d20cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163431#discussion_r824262598
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plantuml-server.nix b/nixos/modules/services/web-apps/plantuml-server.nix
> @@ -20,6 +20,21 @@ in
>          description = "PlantUML server package to use";
>        };
>  
> +      packages = {
> +        jdk = mkOption {
> +          type = types.package;
> +          default = pkgs.jdk17_headless;
> +          defaultText = literalExpression "pkgs.jdk17_headless";

```suggestion
          default = pkgs.jdk;
          defaultText = literalExpression "pkgs.jdk";
```
