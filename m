From: "mendsec" <mendsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Thu, 24 Mar 2022 19:39:59 +0000
Message-ID: <135789.c1078040631@nixpkgs.nixlore.dev>
In-Reply-To: <135789@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#issuecomment-1078040631
X-GitHub-Login: mendsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I receive this message.

`
Unfortunately, we cannot download file CiscoPacketTracer_801_Ubuntu_64bit.deb automatically.
Please go to https://www.netacad.com to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 CiscoPacketTracer_801_Ubuntu_64bit.deb
or
  nix-prefetch-url --type sha256 file:///path/to/CiscoPacketTracer_801_Ubuntu_64bit.deb
`

But the installer now has the name CiscoPacketTracer_811_Ubuntu_64bit.deb

I've downloaded, renamed and tried this below conforms suggested by terminal.

`suporte@SUPORTE-01:~]$ nix-prefetch-url --type sha256 file:///home/suporte/Documentos/CISCO/NETACAD/CiscoPacketTracer_801_Ubuntu_64bit.deb
warning: dumping very large path (> 256 MiB); this may run out of memory
[304.4 MiB DL]
path is '/nix/store/gnyqxprncz4yww49dr0342wzgkxfpa1q-CiscoPacketTracer_801_Ubuntu_64bit.deb'
1gra4cr0vk6mzv4znygqlk7k6h118br405fywx5acmq2m9qk3i88
`

Without success. It's in loop.
