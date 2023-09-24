From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] slack: 4.29.149 -> 4.34.120 (linux), 4.29.149 -> 4.34.119 (darwin)
Date: Sun, 24 Sep 2023 22:41:56 +0000
Message-ID: <257149.c1732687100@nixpkgs.nixlore.dev>
In-Reply-To: <257149@nixpkgs.nixlore.dev>
References: <257149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257149#issuecomment-1732687100
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @delroth Each commit should be individually cherry picked with a reference to the original commit (`-x`), I don't think there's generally any exceptions to doing that when backporting changes as in this PR, rather than e.g. pulling in a singular patch to address security issues.

Ah, I see what you mean - thanks for bringing this up. I don't think the guidelines explicitly *require* this per se, but it's indeed heavily recommended when the cherry picks do apply cleanly. In a case like this I don't think I have a strong preference between cherry-picking the missing series of bumps vs. just squashing it into one big commit, and I don't think this has ever come up as "something one shouldn't do" in any previous backport PR I've dealt with.

I'll bring that up on Matrix to see if others have opinions.
