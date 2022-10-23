From: "DGollings" <DGollings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.playwright: fix path to firefox
Date: Sun, 23 Oct 2022 18:15:41 +0000
Message-ID: <197291.c1288168621@nixpkgs.nixlore.dev>
In-Reply-To: <197291@nixpkgs.nixlore.dev>
References: <197291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197291#issuecomment-1288168621
X-GitHub-Login: DGollings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right @SuperSandro2000 , your efforts so far are appreciated :)

Anyway, sent a PR, but keep in mind: I have a _very_ low understanding of what I'm up to Nix wise. All I can say is this works for me, tested using the Playwright example test suite.

For example, I'm slightly bothered by the double suffix determination, but not sure how to fix that. Nor do I own anything darwin related in order to create/test that.
