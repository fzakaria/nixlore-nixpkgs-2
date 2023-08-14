From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.texlive.fixedHashes: init
Date: Mon, 14 Aug 2023 10:40:53 +0000
Message-ID: <248746.c1677089480@nixpkgs.nixlore.dev>
In-Reply-To: <248746@nixpkgs.nixlore.dev>
References: <248746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248746#issuecomment-1677089480
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> license info for scheme-infraonly is incorrect! Note that order is enforced.
>        > saved: [ gpl2 lgpl21 ]
>        > correct: [ lgpl21 ]

This was spotted by @apfelkuchen6 and fixed in #247798 – where I was patching `texlive.infra`, so I added the `gpl2` license while I was there.
