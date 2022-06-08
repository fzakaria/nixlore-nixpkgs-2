From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkmanager lauch dnsmasq frequently after updated to 22.05
Date: Wed, 08 Jun 2022 03:23:35 +0000
Message-ID: <176554.c1149412750@nixpkgs.nixlore.dev>
In-Reply-To: <176554@nixpkgs.nixlore.dev>
References: <176554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176554#issuecomment-1149412750
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `dnsmasq: spawn: dnsmasq process 16750 exited with error: Other problem (5)`
> 
> Do you have any logs from dnsmasq itself?

If you mean /var/log/dnsmasq.log , there is nothing ,because this error make dnsmasq not work for a long time.
I find the "conf-dir=/gh/prehonor/gitproject/dnsmasq-china-list/,*.conf" in the dnsmasq.conf cause the error,but I have no idea.
