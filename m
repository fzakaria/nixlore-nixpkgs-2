From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: add Dynamic Boost support
Date: Sun, 16 Jul 2023 14:39:57 +0000
Message-ID: <211300.c1637109887@nixpkgs.nixlore.dev>
In-Reply-To: <211300@nixpkgs.nixlore.dev>
References: <211300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211300#issuecomment-1637109887
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piousdeer dbus is enabled by systemd by default so `dbus.enable` is arbitrary. 

Sources:
[openrazer](https://github.com/NixOS/nixpkgs/blob/c06841ba0f7292ec2de4a8d453f69c5f88870c14/nixos/modules/hardware/openrazer.nix#L135) 
[cpupower-gui](https://github.com/NixOS/nixpkgs/blob/c06841ba0f7292ec2de4a8d453f69c5f88870c14/nixos/modules/services/desktops/cpupower-gui.nix#L49) 
[globalprotect-vpn](https://github.com/NixOS/nixpkgs/blob/c06841ba0f7292ec2de4a8d453f69c5f88870c14/nixos/modules/services/networking/globalprotect-vpn.nix#L52) 
the list goes on
