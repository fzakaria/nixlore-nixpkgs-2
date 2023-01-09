From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Mon, 09 Jan 2023 07:31:31 +0000
Message-ID: <207115.rc1064343295@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1064343295
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -0,0 +1,250 @@
> [...]
> +
> +      certificate = mkOption {
> +        type = types.package;
> +        description = lib.mdDoc ''
> +          IPA server CA certificate.
> +
> +          Use `nix-prefetch-url http://$server/ipa/config/ca.crt` to
> +          obtain the file and the hash.

An `example = ...` would be nice here.
