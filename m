From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: refactor
Date: Wed, 23 Mar 2022 14:03:51 +0000
Message-ID: <164078.c1076414209@nixpkgs.nixlore.dev>
In-Reply-To: <164078@nixpkgs.nixlore.dev>
References: <164078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164078#issuecomment-1076414209
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got `network default is not active` when start VM. And 

```
sudo virsh net-start default
error: Failed to start network default
error: internal error: Failed to apply firewall rules /nix/store/6lsqk2s082fw0dwcgqg0mg9hgyhv8265-iptables-1.8.7/bin/iptables -w --table nat --insert POSTROUTING --jump LIBVIRT_PRT: iptables v1.8.7 (nf_tables):  CHAIN_ADD failed (No such file or directory): chain POSTROUTING
```

Is this related? Thanks!
