From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Sun, 22 Jan 2023 15:00:57 +0000
Message-ID: <210666.rc1083470360@nixpkgs.nixlore.dev>
In-Reply-To: <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1083470360
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,231 @@
> [...]
> +        '';
> +      };
> +
> +      checks = mkOption {
> +        default = { };
> +        type = with types; attrsOf checkType;
> +        description = mdDoc ''
> +          - <https://autosuspend.readthedocs.io/enlatestvailable_checks.html>

```suggestion
          - <https://autosuspend.readthedocs.io/en/latest/available_checks.html>
```
looks like the rest of the list went missing?
