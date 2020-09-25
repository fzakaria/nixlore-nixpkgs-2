From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP in initrd does not wait for network device to appear
Date: Fri, 25 Sep 2020 12:14:21 +0000
Message-ID: <98741.c698894667@nixpkgs.nixlore.dev>
In-Reply-To: <98741@nixpkgs.nixlore.dev>
References: <98741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98741#issuecomment-698894667
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to submit a PR, but I'm wondering:
- Is there a way to determine when or wait until network devices appear? Maybe check if `/sys/class/net` is populated?
- Otherwise, how about a `boot.initrd.network.waitForInterfaces` option defaulting to `false` that may be set to `true` or a list of interfaces?
