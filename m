From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rshim for Nvidia BlueField
Date: Sun, 14 May 2023 22:36:35 +0000
Message-ID: <231481.rc1193219794@nixpkgs.nixlore.dev>
In-Reply-To: <231481.rc1193192264@nixpkgs.nixlore.dev>
References: <231481@nixpkgs.nixlore.dev> <231481.rc1193192264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231481#discussion_r1193219794
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rshim.nix b/nixos/modules/services/misc/rshim.nix
> @@ -0,0 +1,99 @@
> [...]
> +      example = "pcie-04:00.2";
> +    };
> +
> +    index = lib.mkOption {
> +      type = with lib.types; nullOr int;
> +      description = lib.mdDoc ''
> +        Specify the index to create device path /dev/rshim<index>. It's also
> +        used to create network interface name tmfifo_net<index>. This option is

Yes you're right. Added it.
