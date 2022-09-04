From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: add serve.virtualRoot option
Date: Sun, 04 Sep 2022 20:02:08 +0000
Message-ID: <189756.rc962362394@nixpkgs.nixlore.dev>
In-Reply-To: <189756.patch.1cdd9a3fe67b@nixpkgs.nixlore.dev>
References: <189756@nixpkgs.nixlore.dev> <189756.patch.1cdd9a3fe67b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189756#discussion_r962362394
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -263,6 +263,15 @@ in {
> [...]
>        serve = {
>          enable = mkEnableOption (lib.mdDoc "Automatic nginx and uwsgi setup for mailman-web");
> +
> +        virtualRoot = mkOption {
> +          default = "/";
> +          example = lib.literalExpression "/lists";
> +          type = types.str;
> +          description = ''

```suggestion
          description = lib.mdDoc ''
```
:)
