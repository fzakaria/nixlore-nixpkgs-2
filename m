From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] slack: 4.29.149 -> 4.34.120 (linux), 4.29.149 -> 4.34.119 (darwin)
Date: Sun, 24 Sep 2023 22:38:35 +0000
Message-ID: <257149.c1732686480@nixpkgs.nixlore.dev>
In-Reply-To: <257149@nixpkgs.nixlore.dev>
References: <257149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257149#issuecomment-1732686480
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delroth Each commit should be individually cherry picked with a reference to the original commit (`-x`), I don't think there's generally any exceptions to doing that when backporting changes as in this PR, rather than e.g. pulling in a singular patch to address security issues.
