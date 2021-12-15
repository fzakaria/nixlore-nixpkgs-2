From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Better description, user and group handling
Date: Wed, 15 Dec 2021 14:46:10 +0000
Message-ID: <150846.rc769694337@nixpkgs.nixlore.dev>
In-Reply-To: <150846.patch.71c423671bce@nixpkgs.nixlore.dev>
References: <150846@nixpkgs.nixlore.dev> <150846.patch.71c423671bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150846#discussion_r769694337
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -178,11 +186,15 @@ in {
> [...]
>          type = with types; nullOr lines;
>          default = defaultConfig;
>          description = ''
> -          Server configuration.
> +          Server configuration, see https://maddy.email for more information.
> +          The default configuration of this module will setup a minimal maddy
> +          instance for mail transfer without TLS encryption. This should
> +          not be used in a production environment.

```suggestion
          instance for mail transfer without TLS encryption.
          
          <note><para>
          This should not be used in a production environment.
          </para></note>
```
Let's make that stand out.
