From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 7.7 -> 7.9
Date: Sat, 28 Nov 2020 05:56:03 +0000
Message-ID: <105207.c735044236@nixpkgs.nixlore.dev>
In-Reply-To: <105207@nixpkgs.nixlore.dev>
References: <105207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105207#issuecomment-735044236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
7.9
	Userspace changes
		Fix library versioning (Jan Engelhardt)
7.8
	Kernel part changes
		Complete backward compatibility fix for package copy of <linux/jhash.h>
		Compatibility: check for kvzalloc() and GFP_KERNEL_ACCOUNT
		netfilter: ipset: enable memory accounting for ipset allocations (Vasily Averin)
		netfilter: ipset: prevent uninit-value in hash_ip6_add (Eric Dumazet)
		Compatibility: use skb_policy() from if_vlan.h if available
		Compatibility: Check for the fourth arg of list_for_each_entry_rcu()
		Backward compatibility fix for the package copy of <linux/jhash.h>
```
