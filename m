From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Fri, 21 Jul 2023 06:56:30 +0000
Message-ID: <244477.rc1270293261@nixpkgs.nixlore.dev>
In-Reply-To: <244477.rc1269577994@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev> <244477.rc1269577994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#discussion_r1270293261
X-GitHub-Login: datafoo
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

Is there a guideline and/or a tool to format descriptions?
