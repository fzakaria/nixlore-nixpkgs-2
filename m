From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Sun, 11 Apr 2021 22:30:41 +0000
Message-ID: <117501.c817383380@nixpkgs.nixlore.dev>
In-Reply-To: <117501@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#issuecomment-817383380
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this is not easy to test for me, as I run 20.09 and this change requires the unstable option `services.redis.unixSocketPerm`.

I'm currently working on the NixOS tests for Mastodon. If they pass for this PR, I'll merge it. But it's still a bit of work to do and my studies make time management difficult rn.
