From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Fri, 26 Nov 2021 01:36:00 +0000
Message-ID: <145506.c979587588@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-979587588
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I'm wondering if it might be better to do the change in this PR so this can be merged first, and I can figure out combined images without holding this up.

Considering the current build uses `rk3328_ddr_786MHz_v1.13`, merging this as-is means there is no useful discernable difference for end-users. Those with "bad hardware" already are using bad training data.

So we can merge this PR without thinking about the *new variant*.

Unless I'm missing something?
