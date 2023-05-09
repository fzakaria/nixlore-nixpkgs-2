From: "skeleten" <skeleten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Move `pam_fprintd.so` after `pam_unix.so`
Date: Tue, 09 May 2023 07:58:34 +0000
Message-ID: <171140.rc1188273465@nixpkgs.nixlore.dev>
In-Reply-To: <171140.rc1055648795@nixpkgs.nixlore.dev>
References: <171140@nixpkgs.nixlore.dev> <171140.rc1055648795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171140#discussion_r1188273465
X-GitHub-Login: skeleten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -542,6 +539,9 @@ let
>              )) +
>            optionalString cfg.unixAuth ''
>              auth sufficient pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} ${optionalString cfg.nodelay "nodelay"} likeauth try_first_pass
> +          '' +
> +                    optionalString cfg.fprintAuth ''

> Address current comments please.

Heya, I was quite busy lately sorry, I'll address the formatting ASAP
