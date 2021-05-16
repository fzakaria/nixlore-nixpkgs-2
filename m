From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: description may not end in period
Date: Sun, 16 May 2021 09:01:20 +0000
Message-ID: <123015.c841789168@nixpkgs.nixlore.dev>
In-Reply-To: <123015@nixpkgs.nixlore.dev>
References: <123015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123015#issuecomment-841789168
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Technically speaking, only one dot is «full stop» punctuation, multiple dots are ellipsis, which has some meaning beyond «the sentenceends here»

That's not the only case though: For example, some descriptions contain the word "tar.gz" end a single period at the end.

I could change the regex to `|.*[^.]|.*\.\.` to allow multiple dots at the end.
