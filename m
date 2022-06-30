From: "JosiahBSharkey" <JosiahBSharkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How do i use iptables legacy
Date: Thu, 30 Jun 2022 19:31:57 +0000
Message-ID: <179741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179741
X-GitHub-Login: JosiahBSharkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Nftables breaks kubernetes so it is unusable also the default firewall is way to insecure I need to be able to set input output forward to default to drop because I dont trust tor without that I need prerouting for full system torify and full router torify and post routing to masquerade between different subnets and vlans


### Steps to reproduce 
The firewall Nat and nftables modules are all broken because they use nftables and that breaks kubernetes


## Technical details
Nftables is broken and not supported by kubernetes and it is the only option I have been able to find for the current version of nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179741
