From: "meh" <meh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables fails to restart after libvirtd gets started
Date: Sat, 23 May 2020 01:58:41 +0000
Message-ID: <88643.c632968168@nixpkgs.nixlore.dev>
In-Reply-To: <88643@nixpkgs.nixlore.dev>
References: <88643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88643#issuecomment-632968168
X-GitHub-Login: meh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, I'm a dummy, digged a little deeper and `iptables-nftables-compat` is just `iptables`, and it's the same for `iptables-nft` in Arch, is the issue just the way the check is done in the `nftables` service?
