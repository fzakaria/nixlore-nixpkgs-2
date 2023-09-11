From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 11 Sep 2023 07:16:08 +0000
Message-ID: <224366.c1713303572@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1713303572
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the links and confirmation!

My incomplete understanding makes me think a quick rebase should work and I've been able to build just fine, so I'll test this over the next weekend and open a PR to anki-sync-server-rs to update / update this package here after confirming it works.

> But one of the issues raised above has been addressed - since 2.1.66, the built-in sync server can be built [without Python](https://docs.ankiweb.net/sync-server.html#with-cargo).

This is great -- if this had been around back in May I might have given up on compatibility with the old modules; I'd be much less reluctant to use this server than the full bundle.

I'm honestly split 50/50 between how much pain it'll be to update in the long run and wanting to keep compatibility with the original anki-sync-server module sqlite db... As long as the anki-sync-server-rs stays this simple to update I guess I can take up ownership for a while, and we can break compat when that ship sails?


(BTW I'll be interested in further notices when the protocol gets updated again, but it'd be selfish to ask you to ping me everytime -- if you have a preference for this (issues on the anki-sync-server-rs project?) I'll be happy to add a watch somewhere)
