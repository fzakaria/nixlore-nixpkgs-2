From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] Revert "python39: 3.9.6 -> 3.9.7"
Date: Wed, 17 Nov 2021 19:49:05 +0000
Message-ID: <141105.c971918311@nixpkgs.nixlore.dev>
In-Reply-To: <141105@nixpkgs.nixlore.dev>
References: <141105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141105#issuecomment-971918311
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A downside of this revert is that [this patch](https://github.com/python/cpython/pull/28053) is not included (the first release containing it is Python 3.9.7). Which means `pkgs.python39` can't really be used reliably on macOS Big Sur right now.
