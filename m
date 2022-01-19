From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tortoisehg: 5.9 -> 6.0
Date: Wed, 19 Jan 2022 15:16:12 +0000
Message-ID: <155636.c1016568561@nixpkgs.nixlore.dev>
In-Reply-To: <155636@nixpkgs.nixlore.dev>
References: <155636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155636#issuecomment-1016568561
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source tarball for tortoisehg that we are using does not seem to ship with
the test suit, which is annoying.

The current test phase attempts to launch the program to ensure that it starts
at all. This approach however fails because errors are reported to the user
through a graphical bug reporter dialog, never exiting by itself. The
`--traceback` option supposed to disable this does not seem to have any effect.

I cannot give this package more time since I am not a user of tortoisehg, but
I do agree that it would be nice to have a working automatic test for it.
