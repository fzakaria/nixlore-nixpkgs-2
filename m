From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest: adds support for lib.extend
Date: Wed, 14 Jun 2023 11:53:51 +0000
Message-ID: <235874.c1591047370@nixpkgs.nixlore.dev>
In-Reply-To: <235874@nixpkgs.nixlore.dev>
References: <235874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235874#issuecomment-1591047370
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @chreekat I'm still confused by your 'code looks different than the description". could you review the first commit first, then the second one.

1. In the first commit, you say "adds support for lib.extend", although it looks like you're actually supporting doing any and everything to `lib`, including replacing it altogether. :) You seem to have a use case that uses `lib.extend`, but that's just a side effect of the change, right?


2. In the first commit's title, you use the present tense to describe the change, which I think is a good practice. But then you go on to write a sentence---also in the present tense---that seems to describe how things used to be before the commit? Or is it providing further details about the effects of your change? I am not sure of your meaning there, so I am not sure what your intended change is.
