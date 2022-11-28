From: "nikhiljha" <nikhiljha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do i use iptables legacy
Date: Mon, 28 Nov 2022 01:14:22 +0000
Message-ID: <179741.c1328402869@nixpkgs.nixlore.dev>
In-Reply-To: <179741@nixpkgs.nixlore.dev>
References: <179741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179741#issuecomment-1328402869
X-GitHub-Login: nikhiljha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> level=warning msg="Failed to install iptables rules" error="unable to run 'iptables -t filter -S' iptables command: exit status 1 stderr="iptables v1.8.7 (nf_tables): table `filter' is incompatible, use 'nft' tool.\n\n"" subsys=iptables

@flokli Here's a logline from cilium (a kubernetes component). The nf_tables backend doesn't support everything it needs.
