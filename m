From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: new mirror with upstream revisions
Date: Sat, 01 Aug 2020 01:42:50 +0000
Message-ID: <93968.c667448846@nixpkgs.nixlore.dev>
In-Reply-To: <93968@nixpkgs.nixlore.dev>
References: <93968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93968#issuecomment-667448846
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://ftp.heanet.ie/mirrors/ctan.org/tex/systems/texlive/tlnet/archive

This is not a good stable mirror for texlive 2019-final, I believe. Even if this one serves relevant tarballs now, they will be removed eventually as texlive 2020 diverges from texlive 2019.

> Provided mirrors do not contain revisions used by upstream.

This is not entirely true. Some of the recent tarballs have the version. I was going to remove the `revision` attribute for those downloads that don't have the revision.
