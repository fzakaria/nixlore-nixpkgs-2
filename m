From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packet Tracer 8 does not launch on sway (nixos-22.05)
Date: Thu, 09 Oct 2025 06:01:54 +0000
Message-ID: <190314.c3384247751@nixpkgs.nixlore.dev>
In-Reply-To: <190314@nixpkgs.nixlore.dev>
References: <190314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190314#issuecomment-3384247751
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot reproduce this in a 25.05 VM on sway or plasma6

i simply have KDE6, downloaded the .deb package and put it inside my /etc/nixos

used the following:

```nix
 environment.systemPackages = with pkgs; [
(pkgs.ciscoPacketTracer8.override { packetTracerSource = /etc/nixos/Programs/Packages/Packet_Tracer822_amd64_signed.deb; })
]
```

may i see your configuration to get to a working state ?
