From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Mon, 18 Apr 2022 20:19:09 +0000
Message-ID: <168826.rc852385174@nixpkgs.nixlore.dev>
In-Reply-To: <168826.rc852380440@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev> <168826.rc852380440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r852385174
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-visionfive.nix b/pkgs/os-specific/linux/kernel/linux-visionfive.nix
> @@ -0,0 +1,41 @@
> [...]
> +    PTP_1588_CLOCK = yes;
> +    STMMAC_ETH = yes;
> +    STMMAC_PCI = yes;
> +  };
> +
> +  extraMeta = {
> +    branch = "visionfive-5.17.y";
> +    maintainers = with lib.maintainers; [ Madouura ];

Sure, I don't mind.
