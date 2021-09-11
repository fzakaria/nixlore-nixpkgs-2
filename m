From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-containers: init at 1.11.2
Date: Sat, 11 Sep 2021 16:20:35 +0000
Message-ID: <93526.rc706631679@nixpkgs.nixlore.dev>
In-Reply-To: <93526.rc465491384@nixpkgs.nixlore.dev>
References: <93526@nixpkgs.nixlore.dev> <93526.rc465491384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93526#discussion_r706631679
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kata-containers/default.nix b/pkgs/applications/virtualization/kata-containers/default.nix
> @@ -0,0 +1,196 @@
> [...]
> +      "PROXYPATH=${proxy}/libexec/kata-containers/kata-proxy"
> +      "QEMUBINDIR=${qemu}/bin"
> +      "INITRDPATH=${images}/share/kata-containers/kata-containers-initrd.img"
> +      "KERNELDIR=${images}/share/kata-containers"
> +    ];
> +  });
> +
> +in {

Considering that you have several derivations here, I completely agree. I would be willing to merge if you could just accomodate this request, as the rest looks good to me. Thank you!
