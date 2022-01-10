From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.elegy: init at 0.8.4
Date: Mon, 10 Jan 2022 04:49:53 +0000
Message-ID: <154115.c1008542469@nixpkgs.nixlore.dev>
In-Reply-To: <154115@nixpkgs.nixlore.dev>
References: <154115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154115#issuecomment-1008542469
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I believe nixpkgs-review is stuck in some kind of live lock building one of the dependencies for this PR. It's been stuck on this step:
```
[1/19/23 built (7 failed), 381 copied (3912.8/3914.3 MiB), 1382.7 MiB DL] building python3.9-einops-0.3.2 (installCheckPhase): tests.test_layers.test_reduce_symbolic ... ok
```
for around half an hour now. About half of my CPUs have been pegged to 100% the whole time.

I know that this PR doesn't affect einops directly but we ought to get to the bottom of this nonetheless.
