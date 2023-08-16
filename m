From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprine-bin: 2.55.5 -> 2.58.0
Date: Wed, 16 Aug 2023 04:42:57 +0000
Message-ID: <247110.c1679951277@nixpkgs.nixlore.dev>
In-Reply-To: <247110@nixpkgs.nixlore.dev>
References: <247110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247110#issuecomment-1679951277
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n3oney BTW, most people implement their changes on a separate branch other than `master` inside their fork. It makes things easier because:
1.  It makes multitasking easier. You could work on multiple changes with feature branches instead of the master branch.
2.  People may track the feature branch in order to use / test the package before the PR get merged. A feature branch makes it less ambiguous, and people get notified when the branch is deleted, while the master-branch-based workflow moves onto the next PR silently.
