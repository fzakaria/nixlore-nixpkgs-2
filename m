From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sat, 24 Apr 2021 17:57:49 +0000
Message-ID: <119362.c826130013@nixpkgs.nixlore.dev>
In-Reply-To: <119362@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#issuecomment-826130013
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a commit to do `mktexlsr --sort` in light of #102917. The `texmf` output should be reproducible now.

I compiled `scheme-full` and played around, and it seems to work just as well (or as bad) as before.
