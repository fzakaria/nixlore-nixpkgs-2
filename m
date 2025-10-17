From: "arawup" <arawup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers ignore networking.nameservers, even with privateNetwork=true
Date: Fri, 17 Oct 2025 15:09:40 +0000
Message-ID: <162686.c3415977303@nixpkgs.nixlore.dev>
In-Reply-To: <162686@nixpkgs.nixlore.dev>
References: <162686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162686#issuecomment-3415977303
X-GitHub-Login: arawup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds similar to issues that tailscale had when they had to deal with resolv.conf. I hope this helps, and sorry if it is just noise.
In our case the container doesn't have network-manager(`nmcli`), but does have resolved(`systemd-resolve`) and `resolvconf` and the host usually has a combination of all. 
https://tailscale.com/blog/sisyphean-dns-client-linux
