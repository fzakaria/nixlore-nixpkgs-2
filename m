From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 11 Sep 2023 01:01:51 +0000
Message-ID: <224366.c1713005399@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1713005399
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A heads up that the developer of this appears to have abandoned it, and it will fail to work with the next Anki release due to minor protocol changes.

Thanks for the heads up! That's very nice of you.
I was also just pointed out that the project had been abandoned on the nixos forum a couple of days ago, but if the protocol changes this soon this will be more interesting than I thought...

Would you be able to confirm a bit more precisely what protocol change this is about? A quick search on anki commits only turned up https://github.com/ankitects/anki/pull/2329 but I believe the anki-sync-server-rs is already on top of this, and I didn't see any other commit with 'protocol' in the message either merged recently or in recent PRs.


afaiu this (anki-sync-server-rs) appears to be using anki itself to do a bulk of the work, so if just rebasing ought to suffice then I'll be happy to keep rebasing the code for the forseeable future, but it'd help to understand what changed exactly -- I'm sure you've taken compatibility with older clients in consideration but this has been a problem in the past so I'd like to check that too.
(and ultimately I guess even I will finally give in an use the built-in server, but perhaps it'd be acceptable to make it accept the same sqlite format as the anki-sync-server* implementations have been using first?)
