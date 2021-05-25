From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] nixos/manual: document how to install over a serial port
Date: Tue, 25 May 2021 07:30:25 +0000
Message-ID: <124312.rc638527474@nixpkgs.nixlore.dev>
In-Reply-To: <124312.patch.3c0ee5ac102e@nixpkgs.nixlore.dev>
References: <124312@nixpkgs.nixlore.dev> <124312.patch.3c0ee5ac102e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124312#discussion_r638527474
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -46,6 +46,12 @@
>     to increase the font size.
>    </para>
> 
> +  <para>
> +    To install over a serial port connect with <literal>115200n8</literal>
> +    (e.g. <command>picocom -b 115200 /dev/ttyUSB0</command>). When the
> +    bootloader lists boot entries, select the serial console boot entry.

I suppose this what we default to in `services.getty.serialSpeed`?
