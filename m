From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] em100: init at unstable-2022-05-02-86631c9
Date: Sun, 03 Jul 2022 04:01:46 +0000
Message-ID: <178213.rc912426995@nixpkgs.nixlore.dev>
In-Reply-To: <178213.patch.957838ed5747@nixpkgs.nixlore.dev>
References: <178213@nixpkgs.nixlore.dev> <178213.patch.957838ed5747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178213#discussion_r912426995
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/em100/default.nix b/pkgs/misc/drivers/em100/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      - Terminal mode, allowing the SoC to send messages
> +      - Output a trace of SPI commands issued by the SoC
> +      - Reading / writing em100 firmware (dangerous as it can brick your em100)
> +
> +      [1] https://www.dediprog.com/product/EM100Pro-G2
> +      '';
> +    license = licenses.gpl2Plus;
> +    sourceProvenance = [ ];

Fill?
