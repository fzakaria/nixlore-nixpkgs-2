From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add override qemu_full
Date: Wed, 25 Nov 2020 20:43:10 +0000
Message-ID: <94370.r538833741@nixpkgs.nixlore.dev>
In-Reply-To: <94370@nixpkgs.nixlore.dev>
References: <94370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94370#pullrequestreview-538833741
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We shouldn't set it to true unconditionally. I left a comment in the code review.

Also please add the motivation you detailed in your PR description to the commit changing the knob. It will make it much easier for someone (likely neither me nor you) to figure out the *why* when debugging/refactoring something.
