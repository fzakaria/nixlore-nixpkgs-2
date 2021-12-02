From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.2 -> 6.3
Date: Thu, 02 Dec 2021 08:29:19 +0000
Message-ID: <146685.c984398250@nixpkgs.nixlore.dev>
In-Reply-To: <146685@nixpkgs.nixlore.dev>
References: <146685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146685#issuecomment-984398250
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

I asked a hydra run against this PR: https://hydra.nixos.org/jobset/nixpkgs/pr-146685 . Current run is against somewhat older staging state.

My immediate plan is:
1. [done] Rebase against recent `master` run : https://hydra.nixos.org/eval/1727143?compare=1727080&full=0
1. [done] Fix failures against `master`
1. [done] Promote this PR from draft.
