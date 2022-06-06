From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lispPackages: update to Quicklisp 2022-02-20
Date: Mon, 06 Jun 2022 09:19:08 +0000
Message-ID: <176413.c1147240197@nixpkgs.nixlore.dev>
In-Reply-To: <176413@nixpkgs.nixlore.dev>
References: <176413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176413#issuecomment-1147240197
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lukego Does cl-interpol still build after update?

It does for me, yes.

But the question highlights that we really need a systematic way to test for breakages. Have people already looked into this?

I believe that Quicklisp itself tests by separately loading each package in a fresh image. I suppose that we could do that in a shell loop over the packages that we include? But it might be nicer to make a derivation of it.
