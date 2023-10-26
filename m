From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 02:19:38 +0000
Message-ID: <258558.rc1372497650@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1372497650
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,138 @@
> [...]
> +        {
> +          verbose = 3;
> +          allow-new-accounts = true;
> +          auto-approve-new-accounts = true;
> +          encrypt-metadata = true;
> +          enable-webapp = true;
> +        }
> +      '';

Does this need to be a literalExpression? I thought not doing it would yield the same result?

```suggestion
      example = {
        verbose = 3;
        allow-new-accounts = true;
        auto-approve-new-accounts = true;
        encrypt-metadata = true;
        enable-webapp = true;
      };
```
