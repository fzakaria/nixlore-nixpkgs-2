From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell-updates: Example hackage-packages update
Date: Tue, 04 May 2021 10:37:06 +0000
Message-ID: <121624.c831844635@nixpkgs.nixlore.dev>
In-Reply-To: <121624@nixpkgs.nixlore.dev>
References: <121624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121624#issuecomment-831844635
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The message is a bit to wordy (too the point where GitHub contracts it). I'd say best would be `all-cabal-hashes: YYYY-MM-DD -> YYYY-MM-DD` where the first is the old commit date, and the second the new commit date. This is probably more trouble to implement than its worth though, `all-cabal-hashes: Update to <date>` would probably suffice.

Yeah, so. The problem is that the "Update from Hackage .." part is the verbatim upstream commit message. And I had conceptual resistance to parse that message to extract the date …
