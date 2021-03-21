From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mbp2018-bridge-drv: init at 0.01
Date: Sun, 21 Mar 2021 16:21:32 +0000
Message-ID: <113093.rc598303336@nixpkgs.nixlore.dev>
In-Reply-To: <113093.patch.05af647258bf@nixpkgs.nixlore.dev>
References: <113093@nixpkgs.nixlore.dev> <113093.patch.05af647258bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113093#discussion_r598303336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "MCMrARM";
> +    repo = "mbp2018-bridge-drv";
> +    rev = "${version}";
> +    sha256 = "0ac2l51ybfrvg8m36x67rsvgjqs1vwp7c89ssvbjkrcq3y4qdb53";
> +  };
> +
> +  buildPhase = ''
> +    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \

Could makeFlags be used here?
