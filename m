From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 11 Sep 2023 15:50:47 +0000
Message-ID: <224366.c1714156523@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1714156523
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd I was pushing for the switch to the official version before because I was concerned about the longevity of the anki-sync-server-rs project.

Now that it is abandoned I feel it's one more argument in favour of switching to using the official version. Otherwise it seems like you are taking on responsibility for maintaining that project going forward which seems like it might be more work long-term than making the switch.

From @euank 's comment in this thread:

> Fortunately, we actually do end up with that (`anki --syncserver`) packaged and working once #221229 merges!

And @dae 's comment in this thread:

> But one of the issues raised above has been addressed - since 2.1.66, the built-in sync server can be built [without Python](https://docs.ankiweb.net/sync-server.html#with-cargo).

I wonder if there have been sufficient simplifications to building and using the built-in sync server that you might also agree that it's a better option at this point. Looking to hear your opinion on that as I'm kind of far removed from using sync functionality at this point.
