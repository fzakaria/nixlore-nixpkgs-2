From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 06 Feb 2022 20:48:31 +0000
Message-ID: <143134.rc800231295@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r800231295
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -0,0 +1,335 @@
> [...]
> +          };
> +          log_level = lib.mkOption {
> +            description = "Log level of the server.";
> +            default = "default";
> +            type = lib.types.enum [ "default" "verbose" "perfbasic" "perffull" ];
> +          };
> +          role = lib.mkOption {
> +            description = "The role of this server. This affects features available and how replication may interact.";

```suggestion
            description = "The role of this server. This affects the replication relationship and thereby available features.";
```
