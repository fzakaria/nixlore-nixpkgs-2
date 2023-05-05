From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/98] staging-next 2023-05-02
Date: Fri, 05 May 2023 14:52:50 +0000
Message-ID: <229429.c1536380203@nixpkgs.nixlore.dev>
In-Reply-To: <229429@nixpkgs.nixlore.dev>
References: <229429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229429#issuecomment-1536380203
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the gnupg patch-update (in 122e7746ee7) certainly does break notmuch build (on aarch64-linux).  No idea why.

There were at least two different notmuch breakages in the bisected span (even though it's just over several days), so it might be more complicated... though I think this commit introduced the _right_ error (same-looking log as in latest `staging-next`).

EDIT: I did it on `aarch64.nixos.community` so it has the binaries, in case someone wants to play with this.
