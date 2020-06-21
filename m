From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: refer to nixos-hardware
Date: Sun, 21 Jun 2020 16:19:56 +0000
Message-ID: <91216.rc443234779@nixpkgs.nixlore.dev>
In-Reply-To: <91216.patch.e943489f24b0@nixpkgs.nixlore.dev>
References: <91216@nixpkgs.nixlore.dev> <91216.patch.e943489f24b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91216#discussion_r443234779
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -628,6 +628,7 @@ sub generateNetworkingDhcpConfig {
>          write_file($fn, <<EOF);
>  @configuration@
>  EOF
> +        print STDERR "For more hardware-specific settings checkout https://github.com/NixOS/nixos-hardware"

“check out”
