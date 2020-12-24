From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Thu, 24 Dec 2020 14:13:01 +0000
Message-ID: <107505.rc548541145@nixpkgs.nixlore.dev>
In-Reply-To: <107505.patch.8533f37963ca@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.patch.8533f37963ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r548541145
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lotide.nix b/nixos/modules/services/web-apps/lotide.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +      example = "https://example.com/api";
> +    };
> +
> +    apubProxyRewrites= mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = "Set to `true` to make signatures work with the proxy setup.";

```suggestion
      description = "Set to <literal>true</literal> to make signatures work with the proxy setup.";
```
At least I think... I'm not a docbook person :man_shrugging:
