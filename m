From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_17-bin: add support for aarch64-darwin
Date: Fri, 31 Dec 2021 15:50:45 +0000
Message-ID: <152840.c1003405587@nixpkgs.nixlore.dev>
In-Reply-To: <152840@nixpkgs.nixlore.dev>
References: <152840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152840#issuecomment-1003405587
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's sort of hard to say also because Julia pre-packages together too many fragile parts (most of which I don't even care about enough to be able to enumerate, as I only care only for the general-purpose base, not the linear-algebra integrations…) 

Not sure if we have a good comparison. LibreOffice is comparably a pain, but there are some rendering differences with upstream tests that we just shrug off as long as they are not too numerous. But you seem to care about fragile parts of Julia giving reasonable results… 

Nixpkgs is really bad at noticing things are not actually binary yes-or-no, so I doubt we have any reasonable way to mark up the status of Julia on Apple M1.
