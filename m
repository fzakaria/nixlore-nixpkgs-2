From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: fix texlive fonts for xetex
Date: Wed, 26 Apr 2023 21:22:51 +0000
Message-ID: <228196.c1524062156@nixpkgs.nixlore.dev>
In-Reply-To: <228196@nixpkgs.nixlore.dev>
References: <228196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228196#issuecomment-1524062156
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add a test for this?

Bonus points if we have a generic `mkTeXLiveTest` that takes combined scheme, engine, the content of a TeX file, and compiles (with things like `-halt-on-error`, `-interaction-mode=nonstopmode`). There are other tests we can run this way, e.g. hyphenation stuff, I have some of those stashed somewhere.
