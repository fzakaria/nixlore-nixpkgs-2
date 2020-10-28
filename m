From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: refactor to avoid python2 dependency
Date: Wed, 28 Oct 2020 22:18:51 +0000
Message-ID: <101978.c718241121@nixpkgs.nixlore.dev>
In-Reply-To: <101978@nixpkgs.nixlore.dev>
References: <101978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101978#issuecomment-718241121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101978` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- aria
- persepolis
- python37Packages.aria2p
- python38Packages.aria2p
- uget
- uget-integrator

From aria.log:
```
Can't exec "/bin/sh": No such file or directory at /nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/lib/perl5/5.32.0/x86_64-linux-thread-multi/IO/File.pm line 186.
```
