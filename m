From: "Tenzer" <Tenzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add block size to dd command
Date: Fri, 01 Apr 2022 14:03:02 +0000
Message-ID: <166461.c1085942727@nixpkgs.nixlore.dev>
In-Reply-To: <166461@nixpkgs.nixlore.dev>
References: <166461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166461#issuecomment-1085942727
X-GitHub-Login: Tenzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah okay, I'll change it then so it works more universally. This is on macOS:
```
~ % dd if=/dev/zero of=/dev/null bs=1m count=10
10+0 records in
10+0 records out
10485760 bytes transferred in 0.000782 secs (13408900256 bytes/sec)
~ % dd if=/dev/zero of=/dev/null bs=1M count=10
10+0 records in
10+0 records out
10485760 bytes transferred in 0.000712 secs (14727191011 bytes/sec)
```
