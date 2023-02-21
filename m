From: "MasterMind2k" <MasterMind2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS channels very slow on IPv6 network
Date: Tue, 21 Feb 2023 08:42:12 +0000
Message-ID: <217137.c1438058484@nixpkgs.nixlore.dev>
In-Reply-To: <217137@nixpkgs.nixlore.dev>
References: <217137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217137#issuecomment-1438058484
X-GitHub-Login: MasterMind2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a traceoute when things work:
```
$ traceroute -n -I -6 channels.nixos.org
traceroute to channels.nixos.org (2a04:4e42:8e::729), 30 hops max, 80 byte packets
 1  <private>  1.457 ms  1.617 ms  1.870 ms
 2  * * *
 3  <private>  5.824 ms  5.822 ms  5.821 ms
 4  <private>  3.148 ms  5.226 ms  5.224 ms
 5  2001:7f8:13::a505:4113:2  18.009 ms  18.007 ms  18.251 ms
 6  2a04:4e42:8e::729  15.896 ms  16.603 ms  16.431 ms
```
