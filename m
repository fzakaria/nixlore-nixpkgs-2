From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.65.0 -> 1.66.0
Date: Fri, 23 Dec 2022 18:52:17 +0000
Message-ID: <206270.c1364182448@nixpkgs.nixlore.dev>
In-Reply-To: <206270@nixpkgs.nixlore.dev>
References: <206270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206270#issuecomment-1364182448
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there may be a typo in your message, or is that a question?

Either way, assuming I understand your question(?) correctly:
1. libiconv being a dependency to build rustc doesn't matter too much here, and will go away when 1.66 is used to bootstrap; it doesn't propagate anymore.
2. Once enough packages in the repo bump their `libc` version, we can go through and find which ones fail without it, and manually add those. I'd say we can maybe start doing this around March? (Just pulled a date out of thin air.)

Does that clarify things?
