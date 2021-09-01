From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Wed, 01 Sep 2021 01:14:07 +0000
Message-ID: <136340.c909780894@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-909780894
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] I chalked that up to a flaky test suite.

> The current state of the channel is one where zfs is broken with linuxPackages_latest. Hardly an ideal scenario.

If you just want to fix the build for 5.14, the prudent thing to do is to cherry-pick specific commits onto the stable branch [which the ZFS maintainers have done](https://github.com/openzfs/zfs/pull/12506) and are in the process of cutting a release. They have actually ran the tests locally and I trust their judgement.

Waiting a few days doesn't hurt anyone, especially since the channel hasn't advanced yet to include 5.14. It's just been 2 days since the release and I don't understand the rush. Those who somehow *need* 5.14 can cherry-pick themselves. Apparently those people don't need Hydra anyways since [the PR to advance linux_testing](https://github.com/NixOS/nixpkgs/pull/130572) has been ignored for months.
