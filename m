From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: 1.1.16 -> 1.1.17
Date: Tue, 13 Jul 2021 14:21:25 +0000
Message-ID: <130051.c879132283@nixpkgs.nixlore.dev>
In-Reply-To: <130051@nixpkgs.nixlore.dev>
References: <130051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130051#issuecomment-879132283
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't figure out why nixpkgs-review said that borgbackup was broken for darwin.

Can you build it with `nix-build` and provide a normal log?

> On another note, it doesn't need to be part of this PR, but how about using installShellCompletion instead of the explicit manipulation.

I'd rather leave that for someone else. I changed what I'm comfortable with.

> Also it looks like the formatting commit is together with the commit about the tests. Not a big deal, but would have been better if they were separated.

Can still separate them if you see a reasonable value in it.
