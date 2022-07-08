From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Fri, 08 Jul 2022 12:48:08 +0000
Message-ID: <179622.c1178951019@nixpkgs.nixlore.dev>
In-Reply-To: <179622@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#issuecomment-1178951019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Between mine and your comment dasJ is a PR linked which hopefully fixes most of the darwin build problems.

I am planning to rebase this PR at least once more, so I would prefer to cherry pick extra fixes into here or send them directly to master if they already apply there.

> While I believe my approach with scripting this task is more future-proof in the long run, I actually prefer this PR because it fixes additional things as well.

I encountered some problems for example with envoy which I didn't know how to solve and the packages where (more) broken after the hash update, so I ignored them.
