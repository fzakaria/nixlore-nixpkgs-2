From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty leaks packages into system environment
Date: Sun, 08 May 2022 22:53:07 +0000
Message-ID: <171972.c1120501035@nixpkgs.nixlore.dev>
In-Reply-To: <171972@nixpkgs.nixlore.dev>
References: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1120501035
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yeah I should have probably remembered that. 

> (Or it would have to run the child processes from a different, unwrapped process using some kind of systemd magic like GNOME Terminal does.)

I may look into how the GNOME Terminal does this, since this seems like an overall cleaner option.

> ... like hardcoding the paths in source code to avoid this behaviour.

Also may look into this, though I'll need to check how Kitty uses it.

> Similar issue exists for window managers and other shells...

Definitely explains why I was seeing stuff from Qtile as well, since combined those are my terminal and WM.
