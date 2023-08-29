From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.debugpy
Date: Tue, 29 Aug 2023 03:00:51 +0000
Message-ID: <251045.c1696696789@nixpkgs.nixlore.dev>
In-Reply-To: <251045@nixpkgs.nixlore.dev>
References: <251045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251045#issuecomment-1696696789
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also previously reported (if I'm reading the many thousands of lines of output right) to be another instance of https://github.com/NixOS/nixpkgs/issues/230030.

Yep! Looks like this is related to flaky process test timeouts (which are more likely to fail on less powerful / overworked devices). #252070 should fix this!
