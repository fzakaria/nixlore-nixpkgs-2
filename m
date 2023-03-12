From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Linux kernel updates 2023-03-11 + fix brcmfmac driver
Date: Sun, 12 Mar 2023 09:56:52 +0000
Message-ID: <220732.rc1133222644@nixpkgs.nixlore.dev>
In-Reply-To: <220732.rc1133158000@nixpkgs.nixlore.dev>
References: <220732@nixpkgs.nixlore.dev> <220732.rc1133158000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220732#discussion_r1133222644
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
> @@ -62,4 +62,10 @@
>      name = "fix-em-ice-bonding";
>      patch = ./fix-em-ice-bonding.patch;
>    };
> +
> +  # https://lore.kernel.org/linux-wireless/ZAx0TWRBlGfv7pNl@kroah.com/T/#m11e6e0915ab8fa19ce8bc9695ab288c0fe018edf
> +  fix-brcmfmac = {
> +    name = "fix-brcmfmac";
> +    patch = ./fix-brcmfmac.patch;

Thanks good point, done!
