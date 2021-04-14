From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-web: fix build
Date: Wed, 14 Apr 2021 13:41:19 +0000
Message-ID: <119422.c819527145@nixpkgs.nixlore.dev>
In-Reply-To: <119422@nixpkgs.nixlore.dev>
References: <119422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119422#issuecomment-819527145
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly happened in #116672 that introduced this? I originally
> tried to find the issue by sifting the got log and I skipped over
> that.

Oh I'm sorry, that's the wrong PR number thanks to a transcription error
on my part.  It was #116657.  dateutil was propagating setuptools-scm to
mailman-web.


BTW: I have a PR to update again in the works, it'll just take a bit
longer because I'll need to test it first.
