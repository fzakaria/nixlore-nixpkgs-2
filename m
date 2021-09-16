From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] awscli: 1.19.97 -> 1.20.25
Date: Thu, 16 Sep 2021 13:51:25 +0000
Message-ID: <134862.c920921552@nixpkgs.nixlore.dev>
In-Reply-To: <134862@nixpkgs.nixlore.dev>
References: <134862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134862#issuecomment-920921552
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOps on master is currently broken. Otherwise this should be good now.

```
~/dev/nixpkgs master λ nix-build -A nixops                                                                                       1 ↵
error: brotlicffi-1.0.9.2 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```
