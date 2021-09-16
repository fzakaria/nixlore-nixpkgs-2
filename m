From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Thu, 16 Sep 2021 18:33:45 +0000
Message-ID: <136340.c921146521@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-921146521
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To repeat [my comment](https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-909780894) above:

> If you just want to fix the build for 5.14, the prudent thing to do is to cherry-pick specific commits onto the stable branch [which the ZFS maintainers have done](https://github.com/openzfs/zfs/pull/12506) and are in the process of cutting a release. They have actually ran the tests locally and I trust their judgement.

They tested it locally, put it in staging for a while, then released it. They had the confidence to do that and I trust their judgement.

I don't get why you have to be so confrontational. We haven't bumped zfsUnstable to a non-rc version since 2018 and I think that's what we should be doing. As you have mentioned, advanced users already have the ability to pop in an overlay and use whatever version they want to use.
