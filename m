From: "MasterMind2k" <MasterMind2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS channels very slow on IPv6 network
Date: Sun, 26 Feb 2023 10:39:50 +0000
Message-ID: <217137.c1445324292@nixpkgs.nixlore.dev>
In-Reply-To: <217137@nixpkgs.nixlore.dev>
References: <217137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217137#issuecomment-1445324292
X-GitHub-Login: MasterMind2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And a trace route when things don't work:
```
[nix-shell:~]$ traceroute -n -I -6 channels.nixos.org
traceroute to channels.nixos.org (2a04:4e42:8e::729), 30 hops max, 80 byte packets
 1  <private>  1.720 ms  1.878 ms  2.405 ms
 2  * * *
 3  <private>  5.525 ms  5.523 ms  5.521 ms
 4  <private>  5.189 ms  5.187 ms  5.515 ms
 5  2001:7f8::d361:0:1  13.933 ms  13.932 ms  14.130 ms
 6  2a04:4e42:8e::729  17.704 ms  16.311 ms  16.154 ms

```
