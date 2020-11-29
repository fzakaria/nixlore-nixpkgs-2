From: "nuxeh" <nuxeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-bot-rs: init at 0.3.1; nixos/url-bot-rs: init
Date: Sun, 29 Nov 2020 11:32:54 +0000
Message-ID: <105315.c735378985@nixpkgs.nixlore.dev>
In-Reply-To: <105315@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315#issuecomment-735378985
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is awesome, thanks for taking the time to package `url-bot-rs`!

@mweinelt, totally agree about testing, this is something I've been thinking about for a long time, but have no personal experience with nix tests, so wasn't sure about the correct way to do it.

For my own testing I tend to use `inspircd`, since it can simply be run on the command line to give you a working ircd without having to play around with a configuration too much, if at all, and out of all the ircds i tried it seemed by far the easiest in this regard. I had guessed it could be easy enough to run it in a nix-shell for testing, but hadn't thought much further than that. However, it's not in nixpkgs, although I do have a derivation written for it that hasn't been submitted anywhere yet. Maybe this could be a good reason to get `inspircd` submitted too.
