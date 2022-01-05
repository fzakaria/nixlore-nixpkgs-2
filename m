From: "wbadart" <wbadart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-store --optimize` and `nixos-rebuild switch` fail with missing `mobile-broadband-provider-info`
Date: Wed, 05 Jan 2022 21:52:19 +0000
Message-ID: <153532.c1006107071@nixpkgs.nixlore.dev>
In-Reply-To: <153532@nixpkgs.nixlore.dev>
References: <153532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153532#issuecomment-1006107071
X-GitHub-Login: wbadart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little extra detail, I'm running on a Lenovo ThinkPad T470 without mobile/LTE capabilities. Here are the details about the wireless adapter from `lshw`:

```
           *-network
                description: Wireless interface
                physical id: 0
                bus info: pci@0000:04:00.0
                logical name: wlp4s0
                version: 78
                serial: 88:b1:11:bd:2a:c2
                width: 64 bits
                clock: 33MHz
                capabilities: pm msi pciexpress bus_master cap_list ethernet physical wireless
                configuration: broadcast=yes driver=iwlwifi driverversion=5.10.81 firmware=36.ca7b901d.0 8265-36.ucode ip=192.168.0.7 latency=0 link=yes multicast=yes wireless=IEEE 802.11
                resources: irq:132 memory:ec100000-ec101fff
```
