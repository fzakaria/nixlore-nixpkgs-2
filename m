From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toGitINI hangs on derivations
Date: Sat, 11 Sep 2021 21:54:22 +0000
Message-ID: <137390.c917486117@nixpkgs.nixlore.dev>
In-Reply-To: <137390@nixpkgs.nixlore.dev>
References: <137390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137390#issuecomment-917486117
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there a context where a derivation would even be a valid input for this function? If not perhaps a simple fix would be to test for a derivation as input and simply throw a warning instead of continuing computation.
