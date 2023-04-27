From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Thu, 27 Apr 2023 11:40:41 +0000
Message-ID: <228422.rc1179025711@nixpkgs.nixlore.dev>
In-Reply-To: <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev> <228422.patch.1c963cea481f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#discussion_r1179025711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -0,0 +1,154 @@
> [...]
> +        options = {
> +          enable = mkEnableOption (lib.mdDoc "Gitea Actions Runner instance");
> +
> +          name = mkOption {
> +            type = str;
> +            example = literalExpression ''
> +              config.networking.hostName
> +            '';

```suggestion
            example = literalExpression "config.networking.hostName";
```
wouldn't this before add new lines to the doc?
