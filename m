From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Mon, 09 Jan 2023 07:35:09 +0000
Message-ID: <207115.rc1064345167@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1064343295@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1064343295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1064345167
X-GitHub-Login: s1341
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

Ok. I'll provide one.
