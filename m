From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump pocketsphinx/sphinxbase
Date: Sun, 24 Apr 2022 19:10:26 +0000
Message-ID: <169609.c1107900090@nixpkgs.nixlore.dev>
In-Reply-To: <169609@nixpkgs.nixlore.dev>
References: <169609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169609#issuecomment-1107900090
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't be opposed to removing it altogether. Only parlatype seems to depend on this, and parlatype is unmaintained in nixpkgs as well (the only bumps I've seen are from r-ryantm and the original submitter @melchips never left any review comments on bumps). (Parlatype is still working though, I tested it with this PR)

There's also a haskell package (cut-the-crap) depending on this, but it's marked broken...

So I think it may be better to remove these packages.
