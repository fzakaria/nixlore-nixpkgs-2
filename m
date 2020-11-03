From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-network-ssh: fix test
Date: Tue, 03 Nov 2020 10:21:57 +0000
Message-ID: <102530.r522356539@nixpkgs.nixlore.dev>
In-Reply-To: <102530@nixpkgs.nixlore.dev>
References: <102530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102530#pullrequestreview-522356539
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given that the current version of `initrd.network.ssh` works, while still having some quirks, I also find it important to have a working test for it, so I'm with @Ma27 on this approach.
These two extra commands in the test should be removed when the fixes to the module are added, for example in the mentioned PR.

Reviewed-by: WilliButz <WilliButz@users.noreply.github.com>
