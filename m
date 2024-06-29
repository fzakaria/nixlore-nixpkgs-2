From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.getLicenseFromSpdxIdOr: init
Date: Sat, 29 Jun 2024 18:32:57 +0000
Message-ID: <149990.rc1659939911@nixpkgs.nixlore.dev>
In-Reply-To: <149990.rc1653882815@nixpkgs.nixlore.dev>
References: <149990@nixpkgs.nixlore.dev> <149990.rc1653882815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149990#discussion_r1659939911
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -147,15 +146,36 @@ rec {
> [...]
> +  /* Get the corresponding attribute in lib.licenses from the SPDX ID,
> +     or fallback to the given default value.
> +     For SPDX IDs, see https://spdx.org/licenses
> +
> +     Type:
> +       getLicenseFromSpdxIdOr :: str -> Any -> Any
> +
> +     Example:

Tests added for `getLicenseFromSpdxIdOr`
