From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sun, 30 Oct 2022 21:27:26 +0000
Message-ID: <191768.c1296354799@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1296354799
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reverting would also have been an option (although it seems people have already started migrating their configuration), this would also have alleviated the pressure on you to get this done in time for the 22.11 release which is coming up relatively quickly.

Frankly, I was very surprised the merge happened before 22.11 release, I was assuming it will be there later (apparently, it hasn't landed in the stable branch yet, which I hope will continue to be the case). Perhaps it is my own misunderstanding of "Added a release notes entry if the change is significant" line: I considered that to be a hard requirement, not a sign of the readniess to merge.

As for the documentation part, can you please share the pain points you've encountered? I am very bad at writing documentation (and I don't particularly like the process), so I mostly just copy-pasted the release note from some other module. I don't think I've seen RFC42 migrations describing the exact details on how to do them, even though I do agree that this is not a good UX. I will try to make the most out of it.

As a side note: over half of the actual documentation vanished completely due to the bug with how documentation is rendered when `types.either` is used. I am immensely salty about that and how there's no easy fix. I'm also not too familiar with how release notes are even written: from my understanding of it, there's no space for proper description of the migration path. Perhaps someone knows more about the conventions that are currently in play in NixOS release notes?

As another side note: oh God. With the half of the documentation gone due to a bug, and the release notes not being rendered because they aren't even up, the migration path really is horrific. I might have picked a wrong "good first issue", huh.
