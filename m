From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Sun, 06 Aug 2023 21:58:59 +0000
Message-ID: <247490.c1666977058@nixpkgs.nixlore.dev>
In-Reply-To: <247490@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#issuecomment-1666977058
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need to change nixpkgs' triples for these platforms?  Changing our triples for these platforms will be awkward for anybody already using them.

#165836 is fixed by #235230 with the added benefit of not requiring that we always use most-canonical triples.

If we're going to require always-most-canonical triples we should do that everywhere, not just for certain platforms.
