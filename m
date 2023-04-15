From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/make-disk-image: fix contents dir paths
Date: Sat, 15 Apr 2023 17:25:21 +0000
Message-ID: <226214.rc1167590454@nixpkgs.nixlore.dev>
In-Reply-To: <226214.patch.a711e445cc05@nixpkgs.nixlore.dev>
References: <226214@nixpkgs.nixlore.dev> <226214.patch.a711e445cc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226214#discussion_r1167590454
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/ec2.nix b/nixos/tests/common/ec2.nix
> @@ -36,6 +37,8 @@ with pkgs.lib;
>                  "create",
>                  "-f",
>                  "qcow2",
> +                "-F",
> +                "qcow2",

Modification of this file should go in a separate commit to keep clean history
