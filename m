From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] famistudio: init source-built version
Date: Sun, 03 Dec 2023 21:31:47 +0000
Message-ID: <243238.c1837606481@nixpkgs.nixlore.dev>
In-Reply-To: <243238@nixpkgs.nixlore.dev>
References: <243238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243238#issuecomment-1837606481
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need both? If there is no strong reason, please remove the bin variant.

1. `bin` is trivial to maintain, compared to all this song-and-dance to get the source-built version patched-up & built
2. Can be a good comparisons, in case something misbehaves in one of the builds due to subtle issues
3. I don't think there's any kind of policy *against* it? Ghidra was also binary-first, then a source-built version was added next to it.
