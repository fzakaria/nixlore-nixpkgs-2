From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.xmm7360-pci: init at unstable-2021-05-18
Date: Mon, 19 Jul 2021 11:38:14 +0000
Message-ID: <130629.rc672221042@nixpkgs.nixlore.dev>
In-Reply-To: <130629.patch.5f96461c785b@nixpkgs.nixlore.dev>
References: <130629@nixpkgs.nixlore.dev> <130629.patch.5f96461c785b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130629#discussion_r672221042
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xmm7360-pci/default.nix b/pkgs/os-specific/linux/xmm7360-pci/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/xmm7360/xmm7360-pci";
> +    description = "PCI driver for Fibocom L850-GL modem based on Intel XMM7360 modem";
> +    downloadPage = "https://github.com/xmm7360/xmm7360-pci";
> +    license = licenses.isc;
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
    maintainers = with maintainers; [ flokli hexa ];
```
