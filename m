From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sat, 28 May 2022 22:20:30 +0000
Message-ID: <175128.rc884184402@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884184402
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,49 @@
> [...]
>  :::
>  
> +An alternative is [USBImager](https://gitlab.com/bztsrc/usbimager/#usbimager),
> +which is very simple and does not connect to the internet. Download the version
> +with write-only (wo) interface for your system. Start the program,
> +select the image, select the USB flash drive and click "Write".
> +
> +## Creating bootable USB flash drive from Terminal on Linux {#sec-booting-from-usb-linux}

```suggestion
## Creating bootable USB flash drive from the Terminal on Linux {#sec-booting-from-usb-linux}
```

or *a* terminal.

(See also the macOS section)
