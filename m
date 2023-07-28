From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jcef: 654 -> 672
Date: Fri, 28 Jul 2023 08:37:31 +0000
Message-ID: <245717.c1655280855@nixpkgs.nixlore.dev>
In-Reply-To: <245717@nixpkgs.nixlore.dev>
References: <245717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245717#issuecomment-1655280855
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, when I try to run idea-ultimate (from result/bin), I can't open markdown files. See attached Stracktrace

Ah, it appears you also need version 2023.2 for this to work, so you also need #245566. I'll put this in draft until that PR is merged and then rebase this.
