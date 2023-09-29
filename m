From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make Quarto available on all platforms
Date: Fri, 29 Sep 2023 14:46:44 +0000
Message-ID: <258043.c1741011672@nixpkgs.nixlore.dev>
In-Reply-To: <258043@nixpkgs.nixlore.dev>
References: <258043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258043#issuecomment-1741011672
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow I somehow missed that... but I’ve removed this line: https://github.com/NixOS/nixpkgs/blob/8a86b98f0ba1c405358f1b71ff8b5e1d317f5db2/pkgs/development/libraries/quarto/default.nix#L84

such that builds on any platform. I tested it on Github Actions (ubuntu x86_64 and macos x86_64) and on my RPI (ubuntu arm64). @sagikazarmark tested on an M1 Mac as well.

I’ve had some trouble with Git, but the latest commit should be fine now. I’ll update the title.

Sorry this is my first time contributing: how can I make only the last commit part of this PR?
