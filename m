From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions discussion
Date: Mon, 07 Dec 2020 10:31:37 +0000
Message-ID: <105783.c739829156@nixpkgs.nixlore.dev>
In-Reply-To: <105783@nixpkgs.nixlore.dev>
References: <105783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105783#issuecomment-739829156
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think automated tests could prevent the issue for this case.  Ensuring updates don't break existing profiles is hard.  It is not unusual that [tests are bigger than actual code](https://www.sqlite.org/testing.html).  Careful reviews and manual tests could save us, though I was too late to review it.  An option is enforcing two or more approving reviews for non-trivial changes.  For trivial changes, a committer can attach a label and make a bot approves it automatically.  It would increase stale PRs, though.
