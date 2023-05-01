From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Mon, 01 May 2023 16:56:57 +0000
Message-ID: <227401.rc1181718955@nixpkgs.nixlore.dev>
In-Reply-To: <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1181718955
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -215,6 +214,65 @@ in {
> [...]
> +          description = lib.mdDoc ''
> +            Arguments for the specific certificate loader. Note that Maddy uses
> +            secure defaults for the TLS configuration so there is no need to
> +            change anything in most cases.
> +            See [upstream manual](https://maddy.email/reference/tls/) for
> +            available options.
> +          '';
> +          default = null;

```suggestion
          type = types.lines;
          description = lib.mdDoc ''
            Arguments for the specific certificate loader. Note that Maddy uses
            secure defaults for the TLS configuration so there is no need to
            change anything in most cases.
            See [upstream manual](https://maddy.email/reference/tls/) for
            available options.
          '';
          default = "";
```
