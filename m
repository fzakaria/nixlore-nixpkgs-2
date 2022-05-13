From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhd2vl: fix the tests
Date: Fri, 13 May 2022 00:09:17 +0000
Message-ID: <172443.c1125532718@nixpkgs.nixlore.dev>
In-Reply-To: <172443@nixpkgs.nixlore.dev>
References: <172443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172443#issuecomment-1125532718
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you check aarch64?

> Yeah, the weird behavior (which predates this PR) is confirmed: the patch to the tests **must** be applied on x86_64 and **must not** be applied on aarch64.

@Mindavi the following just occurred to me: in light of the fact that this package produces nondeterministically-parenthesized outputs, and has not been updated since 2018, perhaps this would have been a good time to start the process of culling this package from the herd by allowing it to be marked as broken.  I realized that ZHF is essentially nixpkgs' mechanism for managing this culling process.  Perhaps your comment was a hint to this effect.

If I interfered with that process, I apologize.  I have no particular use or need for this package.

Going forward, I'll take a moment to consider whether packages still belong in nixpkgs, before fixing them.
