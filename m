From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docbook to CommonMark Best Practices
Date: Mon, 29 Mar 2021 19:45:14 +0000
Message-ID: <105243.c809662874@nixpkgs.nixlore.dev>
In-Reply-To: <105243@nixpkgs.nixlore.dev>
References: <105243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105243#issuecomment-809662874
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git diff` does not wrap (your pager might, but it's quite sensible to have it configured not to, so that it doesn't character wrap code and such).  With hard wrapping, `git diff --word-diff` will produce a diff that isn't just one line scrolling off the terminal, and also only shows the useful prose changes.  With soft wrapping, there's no way to get a nice diff with a sensibly configured pager.
