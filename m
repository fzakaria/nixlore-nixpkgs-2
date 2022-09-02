From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Fri, 02 Sep 2022 13:40:34 +0000
Message-ID: <188949.rc961691846@nixpkgs.nixlore.dev>
In-Reply-To: <188949@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r961691846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk/default.nix b/nixos/modules/services/mail/listmonk/default.nix
> @@ -0,0 +1,181 @@
> [...]
> +        description = lib.mdDoc "Package to use for this service";
> +      };
> +      settings = mkOption {
> +        type = types.submodule {
> +          freeformType = tomlFormat.type;
> +        };
> +        description = lib.mdDoc ''Static settings set in the config.toml, see <https://github.com/knadh/listmonk/blob/master/config.toml.sample> for details.
> +        You can set secrets using the secretFile option with environment variables following <https://listmonk.app/docs/configuration/#environment-variables>.'';

```suggestion
        description = lib.mdDoc ''
          Static settings set in the config.toml, see <https://github.com/knadh/listmonk/blob/master/config.toml.sample> for details.
          You can set secrets using the secretFile option with environment variables following <https://listmonk.app/docs/configuration/#environment-variables>.
        '';
```
