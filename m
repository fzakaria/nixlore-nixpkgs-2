From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser-qt5: replace qt5.qutebrowser
Date: Wed, 08 Nov 2023 05:46:03 +0000
Message-ID: <251671.c1801131995@nixpkgs.nixlore.dev>
In-Reply-To: <251671@nixpkgs.nixlore.dev>
References: <251671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251671#issuecomment-1801131995
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you imagine how bonkers it would be if every package that depended on python had three top-level variations?

It would be. That's why you have to use `override` if you want to use a different Python version with a Python *application*. I think that would be a perfectly fine solution with qutebrowser too, but I think `qutebrowser-qt5` can be added for *your* convenience.
