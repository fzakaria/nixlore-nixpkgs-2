From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Redox OS as a target
Date: Tue, 21 Jul 2020 20:23:13 +0000
Message-ID: <93568.c662086977@nixpkgs.nixlore.dev>
In-Reply-To: <93568@nixpkgs.nixlore.dev>
References: <93568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93568#issuecomment-662086977
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hesitate to endorse adding a new libc without a clear way to test 

I understand this. I just force-pushed a commit to this PR to remove `platforms.linux` from relibc's `meta.platforms`. I think it would be cool to allow relibc for Linux packages, but not in this PR.

However, I don't see any harm in keeping relibc, with Redox as the only supported platform.
