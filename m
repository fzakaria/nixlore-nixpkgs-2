From: "lukebfox" <lukebfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops_unstable has insecure dependency
Date: Fri, 03 Feb 2023 09:37:24 +0000
Message-ID: <214229.c1415483321@nixpkgs.nixlore.dev>
In-Reply-To: <214229@nixpkgs.nixlore.dev>
References: <214229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214229#issuecomment-1415483321
X-GitHub-Login: lukebfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's pulled in by hetzner cloud's client library `hcloud@1.18.0`here:
https://github.com/lukebfox/nixops-hetznercloud/blob/813b10d96f8de818172c473fd9e4d4d102037b1f/poetry.lock#L243
I see that `hcloud@1.18.2` has [removed](https://github.com/hetznercloud/hcloud-python/issues/172) the future dependency, so I'll update this dependency this weekend.
