From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 19 Aug 2021 22:14:23 +0000
Message-ID: <106574.rc692521856@nixpkgs.nixlore.dev>
In-Reply-To: <106574.patch.076f6e2d9482@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.patch.076f6e2d9482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r692521856
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-zfs-image.nix b/nixos/lib/make-zfs-image.nix
> @@ -0,0 +1,340 @@
> [...]
> +    vdi = "vdi";
> +    vpc = "vhd";
> +    raw = "img";
> +  }.${formatOpt} or formatOpt;
> +  bootFilename = "nixos.boot${filenameSuffix}";
> +  rootFilename = "nixos.root${filenameSuffix}";
> +
> +  # FIXME: merge with channel.nix / make-channel.nix.

FIXME when?
