From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: warn users that drmSupport=false argument does nothing
Date: Sat, 07 May 2022 12:54:56 +0000
Message-ID: <171929.c1120205049@nixpkgs.nixlore.dev>
In-Reply-To: <171929@nixpkgs.nixlore.dev>
References: <171929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171929#issuecomment-1120205049
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The message feels a bit too wordy to me. Maybe just keep the last part about the policy file?

Ok, how does [this](https://github.com/NixOS/nixpkgs/pull/171929/commits/b3455a74e2f7d2635d98d1fd61a89484341cbb6a) look?

I really want to keep a link to the commit because it really is the best and only objective evidence that a silent and radical behavior change was made.  Otherwise we get long discussions and hemming and hawing about "oh, I forgot about that, hey, it never worked anyway" etc etc.

Frankly if the Nixpkgs Dieties declared that this `throw` had to be a single line of text, I'd `throw` that `hg.mozilla.org` url; there's no shorter or better explanation of the problem.  The commit really speaks for itself.
