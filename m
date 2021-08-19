From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 19 Aug 2021 20:22:27 +0000
Message-ID: <106574.rc692457948@nixpkgs.nixlore.dev>
In-Reply-To: <106574.patch.bd38b059eae0@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.patch.bd38b059eae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r692457948
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-options.nix b/nixos/modules/virtualisation/amazon-options.nix
> @@ -1,7 +1,48 @@
> [...]
> +          internal = true;
> +          description = ''
> +            Whether the EC2 instance uses a ZFS root.
> +          '';
> +        };
> +
> +
> +

```suggestion
```
