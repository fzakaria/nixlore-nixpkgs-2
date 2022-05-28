From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sat, 28 May 2022 17:20:42 +0000
Message-ID: <175128.rc884158648@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884158648
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -33,7 +60,7 @@ To install over a serial port connect with `115200n8` (e.g.
>  `picocom -b 115200 /dev/ttyUSB0`). When the bootloader lists boot
>  entries, select the serial console boot entry.
>  
> -### Networking in the installer {#sec-installation-booting-networking}
> +### Networking in the installer {#sec-installation-manual-networking}

Maybe also preserve the old anchor to keep external links working:
```suggestion
### Networking in the installer {#sec-installation-manual-networking}
[]{#sec-installation-booting-networking} <!-- legacy anchor -->

```
