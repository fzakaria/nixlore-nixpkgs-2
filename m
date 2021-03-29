From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Mon, 29 Mar 2021 07:09:05 +0000
Message-ID: <117881.c809129316@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-809129316
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how things are handled by the Nixpkgs community

Note that there is no consensus  on basically anything (but top-level warning prohibition works as a piece of code, so that's definitely there). A lot of people want to minimise the number of extra versions around, but for large packages especially where «working» is a complicated notion having multiple version happens.

> Would it be frowned upon if I broke out an expression to build LLVM out of the main Julia expression using the same source?

I think it should be fine.
