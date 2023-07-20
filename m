From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Thu, 20 Jul 2023 14:49:42 +0000
Message-ID: <244477.rc1269577994@nixpkgs.nixlore.dev>
In-Reply-To: <244477.patch.c3fc35cef7c2@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev> <244477.patch.c3fc35cef7c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#discussion_r1269577994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -566,6 +576,27 @@ let
> [...]
> +        inherit (defaultAndText "credentials" {}) default defaultText;
> +        description = lib.mdDoc ''
> +          Environment variables to set for the cert's service for your selected
> +          dnsProvider.
> +          To find out what values you need to set, consult the documentation at
> +          <https://go-acme.github.io/lego/dns/> for the corresponding dnsProvider.
> +          This is an alternative to credentialsFile.
> +          Variables suffixed by "_FILE" are passed securely with `LoadCredential=`.

```suggestion
          Environment variables to set for the certificate's service for your selected dnsProvider.
          To find out what values you need to set, consult the documentation at
          <https://go-acme.github.io/lego/dns/> for the corresponding dnsProvider.
          This is an alternative to credentialsFile.
          Variables suffixed by "_FILE" are passed securely with `LoadCredential=`.
```
