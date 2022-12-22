From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 22 Dec 2022 00:21:51 +0000
Message-ID: <207115.rc1054967016@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1054885422@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1054885422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1054967016
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ipa.nix b/nixos/modules/config/ipa.nix
> @@ -0,0 +1,241 @@
> [...]
> +      enable = mkEnableOption "FreeIPA domain integration";
> +
> +      certificate = mkOption {
> +        type = types.package;
> +        description = ''
> +          IPA server CA certificate.
> +
> +          Use `nix-prefetch-url http://$server/ipa/config/ca.crt` to

The cert comes from the *server*. This PR deals with the client.
