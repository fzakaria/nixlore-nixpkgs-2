From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/rebase.yml: rebase for multiple branches
Date: Wed, 17 Feb 2021 23:13:09 +0000
Message-ID: <110843.c780915845@nixpkgs.nixlore.dev>
In-Reply-To: <110843@nixpkgs.nixlore.dev>
References: <110843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110843#issuecomment-780915845
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried rebasing on the same branch and for some reason that is prohibited.

> Can't rebase 20.09/microcodeIntel from release-20.09 onto release-20.09 (PR:113521 COMMITS:1)

Rebasing became necessary when an eval error hit release-20.09 and allowing rebase onto the same base would've been useful.
