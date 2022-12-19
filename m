From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klingon-piqad-hasta: Init at 203
Date: Mon, 19 Dec 2022 22:12:59 +0000
Message-ID: <151390.c1358478998@nixpkgs.nixlore.dev>
In-Reply-To: <151390@nixpkgs.nixlore.dev>
References: <151390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151390#issuecomment-1358478998
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

urandom2: Thanks for the review.

> you should be able to pass postFetch to fetchzip in via attrs:

Well, sort of.  #173430 changed how that works.  Ever since, it has been unclear how to package fonts (see #193478 and now #204925).

Oh hey, today is this PR's 1-year birthday.  :/

I think I'll withdraw / "convert to draft" this PR until the folks on #204925 determine how fonts are supposed to be packaged.  :(
