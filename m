From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Sun, 01 May 2022 16:09:32 +0000
Message-ID: <170953.rc862493656@nixpkgs.nixlore.dev>
In-Reply-To: <170953.r958606755@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.r958606755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r862493656
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,291 @@
> [...]
> +      description = "Open the web interface port in the firewall for photoprism.";
> +    };
> +
> +    databaseDriver = mkOption {
> +      type = types.enum [ "sqlite" "mysql" ];
> +      default = "sqlite";
> +      description = ''
> +        Database driver, select mysql to use an embedded database.

```suggestion
        Database driver, select <literal>"sqlite"</literal> to use an embedded database.
```
