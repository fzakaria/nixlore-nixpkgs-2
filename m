From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: fix texlive fonts for xetex
Date: Wed, 26 Apr 2023 22:43:21 +0000
Message-ID: <228196.c1524127941@nixpkgs.nixlore.dev>
In-Reply-To: <228196@nixpkgs.nixlore.dev>
References: <228196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228196#issuecomment-1524127941
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bonus points if we have a generic mkTeXLiveTest that takes combined scheme, engine, the content of a TeX file, and compiles (with things like -halt-on-error, -interaction-mode=nonstopmode). There are other tests we can run this way, e.g. hyphenation stuff, I have some of those stashed somewhere.

I really like this idea, but not in this PR :).  I have piggy-backed a simple test onto the similar luaotfload-test for now.
