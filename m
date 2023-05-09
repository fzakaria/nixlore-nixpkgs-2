From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] several typos
Date: Tue, 09 May 2023 08:01:00 +0000
Message-ID: <230753.rc1188276114@nixpkgs.nixlore.dev>
In-Reply-To: <230753@nixpkgs.nixlore.dev>
References: <230753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230753#discussion_r1188276114
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -622,7 +622,7 @@ sub getEfiTarget {
>          if (($grubTarget eq "") || ($grubTargetEfi eq "")) { die }
>          else { return "both" }
>      } elsif (($grub ne "") && ($grubEfi eq "")) {
> -        # TODO: It would be safer to disallow non-EFI grub installation if no taget is given.
> +        # TODO: It would be safer to disallow non-EFI grub installation if no target is given.

This could trigger package rebuilds.
