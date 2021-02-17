From: "lordcirth" <lordcirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Wed, 17 Feb 2021 15:44:24 +0000
Message-ID: <100871.c780647990@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#issuecomment-780647990
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would there be a way to write a test for this service?

You'd need to spawn 2 containers, connect them, pass data back and forth.  I think this PR should go ahead without automated tests. It's been taking long enough. I'm trying to figure out `nixos-build-vms` to do some tests.
