From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: avoid build-only references in 'mutt -v'
Date: Thu, 06 Jul 2023 18:11:07 +0000
Message-ID: <241854.c1624115828@nixpkgs.nixlore.dev>
In-Reply-To: <241854@nixpkgs.nixlore.dev>
References: <241854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241854#issuecomment-1624115828
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `neomutt` suffers from the same issue I think. Can we add the patch there too?

Looking at `neomutt` it's a bit different: it does not retain the compiler and does not pull mush in directly. Mail closure blow up of `neomutt` loos like `git` indirect dependency via `notmuch`.
