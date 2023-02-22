From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Wed, 22 Feb 2023 22:41:09 +0000
Message-ID: <172237.rc1115052961@nixpkgs.nixlore.dev>
In-Reply-To: <172237.rc1112947086@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.rc1112947086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r1115052961
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -0,0 +1,124 @@
> [...]
> +    warnings = [
> +      ''RFC-0125 is not merged yet, this is a feature preview of bootspec.
> +        The schema is not definitive and features are not guaranteed to be stable until RFC-0125 is merged.
> +        See:
> +        - https://github.com/NixOS/nixpkgs/pull/172237 to track merge status in nixpkgs.
> +        - https://github.com/NixOS/rfcs/pull/125 to track RFC status.
> +      ''
> +    ];

An other way to turn it off is to merge RFC-0125 :)
