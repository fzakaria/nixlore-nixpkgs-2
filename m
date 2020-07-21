From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: fix compilation on darwin
Date: Tue, 21 Jul 2020 13:01:32 +0000
Message-ID: <93585.c661846742@nixpkgs.nixlore.dev>
In-Reply-To: <93585@nixpkgs.nixlore.dev>
References: <93585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93585#issuecomment-661846742
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > NOTE: this is a quickfix until a patch is accepted upstream
> 
> Am I right, that this patch is available somewhere online? If that's true it should be retrieved using fetchpatch.

@sikmir it exists only in my fork of nixpkgs, but I'm planning to submit it to dash@vger.kernel.org where development of dash happens. I submitted a PR here first since what I care most about is to have it fixed in nixpkgs and I don't know how long it is going to take to have it included as part of an upstream release
