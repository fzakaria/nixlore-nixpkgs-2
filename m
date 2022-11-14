From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cffi: patch closures to work on M1 machines
Date: Mon, 14 Nov 2022 08:29:27 +0000
Message-ID: <187636.c1313276262@nixpkgs.nixlore.dev>
In-Reply-To: <187636@nixpkgs.nixlore.dev>
References: <187636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187636#issuecomment-1313276262
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried building this on x86_64-darwin and both Python 2.7 and 3.10 cffi tests failed with one error.

@toonn After the most recent rebase, I can build cffi successfully on aarch64-darwin and x86_64-darwin using Python 3.10. There are many errors for me when run against Python 2.7.
