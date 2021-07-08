From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Thu, 08 Jul 2021 20:01:19 +0000
Message-ID: <119856.c876707398@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-876707398
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For aarch64, can we use systemd-boot as the bootloader? On boot, GRUB gives me the following error:

```
file `/boot/grub/arm64-efi/efi_uga.​mod' not found.
```

It boots, but it's not possible to select the system generation through the serial console. systemd-boot seems to work fine from my testing.
