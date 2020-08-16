From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] systemd: 245.6 -> 246
Date: Sun, 16 Aug 2020 13:06:32 +0000
Message-ID: <94354.c674524485@nixpkgs.nixlore.dev>
In-Reply-To: <94354@nixpkgs.nixlore.dev>
References: <94354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94354#issuecomment-674524485
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I planned to talk more with upstream and see if we can get some of the path handling there unified. For now it's probably fine to drop the `lib` output.

This PR probably just needs some more thorough testing in everyday usage, and someone toying with the watchdog options.

Edit: I opened https://github.com/systemd/systemd/issues/16747 for now and will have some more discussion in the following days, but none of this blocks that PR.
