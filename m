From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Sun, 08 May 2022 17:23:01 +0000
Message-ID: <153481.rc867519660@nixpkgs.nixlore.dev>
In-Reply-To: <153481.patch.0f63bd3ba84c@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.patch.0f63bd3ba84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r867519660
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird-lg.nix b/nixos/modules/services/networking/bird-lg.nix
> @@ -0,0 +1,271 @@
> [...]
> +  options = {
> +    services.bird-lg = {
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.bird-lg;
> +        defaultText = literalExpression "pkgs.bird-lg";
> +        description = "The Bird Looking Glass package to use";

```suggestion
        description = "The Bird Looking Glass package to use.";
```
