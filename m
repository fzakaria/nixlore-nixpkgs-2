From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.83.1 -> 7.84.0
Date: Wed, 29 Jun 2022 23:24:39 +0000
Message-ID: <179314.c1170589417@nixpkgs.nixlore.dev>
In-Reply-To: <179314@nixpkgs.nixlore.dev>
References: <179314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179314#issuecomment-1170589417
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> curl> Can't start ssh server due to lack of USER nameUse of uninitialized value $USER in substitution iterator at ./runtests.pl line 3453.

I see that same log message on x86_64-linux as well, it is not the problem. Please check again what error you can find around 324.
