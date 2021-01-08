From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-cluster: Remove go1.14 pinning.
Date: Fri, 08 Jan 2021 03:40:14 +0000
Message-ID: <107941.c756527121@nixpkgs.nixlore.dev>
In-Reply-To: <107941@nixpkgs.nixlore.dev>
References: <107941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107941#issuecomment-756527121
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're going to remove the 1.14 pin, you'll need to bump the version by a few commits, or it builds but doesn't actually work. Maybe add an installCheck so nobody does something like this again (something as simple as `installCheckPhase = "$out/bin/ipfs-cluster-service --help";` woulda caught this)
