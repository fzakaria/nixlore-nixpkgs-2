From: "MasterMind2k" <MasterMind2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS channels very slow on IPv6 network
Date: Sun, 19 Feb 2023 12:47:27 +0000
Message-ID: <217137.c1435980071@nixpkgs.nixlore.dev>
In-Reply-To: <217137@nixpkgs.nixlore.dev>
References: <217137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217137#issuecomment-1435980071
X-GitHub-Login: MasterMind2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I execute `curl -6 https://channels.nixos.org/nixos-unstable` and it simply times out.

Other IPv6 sites work as expected.

This is the IPv6 address that get resolved:

```
$ host channels.nixos.org
channels.nixos.org is an alias for dualstack.v2.shared.global.fastly.net.
dualstack.v2.shared.global.fastly.net has address 146.75.122.217
dualstack.v2.shared.global.fastly.net has IPv6 address 2a04:4e42:8e::729
```
