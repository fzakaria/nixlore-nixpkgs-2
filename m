From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Fri, 07 Jan 2022 16:06:33 +0000
Message-ID: <153825.rc780363299@nixpkgs.nixlore.dev>
In-Reply-To: <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r780363299
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,95 @@
> [...]
> +          Contents of the <literal>teleport.yaml</literal> config file.
> +          The <literal>--config</literal> arguments will only be passed if this set is not empty.
> +
> +          See <link xlink:href="https://goteleport.com/docs/setup/reference/config/"/>.
> +        '';
> +      };
> +
> +      debug.enable = mkEnableOption "debug.";

nit:
```suggestion
      debug.enable = mkEnableOption "debug";
```
