From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: refer to nixos-hardware
Date: Mon, 22 Jun 2020 08:42:08 +0000
Message-ID: <91216.rc443404432@nixpkgs.nixlore.dev>
In-Reply-To: <91216.patch.e943489f24b0@nixpkgs.nixlore.dev>
References: <91216@nixpkgs.nixlore.dev> <91216.patch.e943489f24b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91216#discussion_r443404432
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -628,6 +628,7 @@ sub generateNetworkingDhcpConfig {
>          write_file($fn, <<EOF);
>  @configuration@
>  EOF
> +        print STDERR "For more hardware-specific settings check out https://github.com/NixOS/nixos-hardware"

=> `For more hardware-specific settings, see https://github.com/NixOS/nixos-hardware.`
