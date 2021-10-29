From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: init
Date: Fri, 29 Oct 2021 00:47:42 +0000
Message-ID: <142891.rc738863819@nixpkgs.nixlore.dev>
In-Reply-To: <142891.patch.46180e407e52@nixpkgs.nixlore.dev>
References: <142891@nixpkgs.nixlore.dev> <142891.patch.46180e407e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142891#discussion_r738863819
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -0,0 +1,71 @@
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.xmrig;
> +        example = literalExpression "pkgs.xmrig-mo";
> +        description = "XMRig package to use.";
> +      };
> +
> +      settings = lib.mkOption {

Inconsistent reference: above you are referencing as mkOption from the with lib scope and here you are referencing using the lib attr
