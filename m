From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] man-db: add support for zstd + fix undeclared runtime deps
Date: Mon, 18 Apr 2022 20:50:42 +0000
Message-ID: <121147.c1101755621@nixpkgs.nixlore.dev>
In-Reply-To: <121147@nixpkgs.nixlore.dev>
References: <121147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121147#issuecomment-1101755621
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling this now shows this error, causing the build to fail:

`Found an erroneous dependency on groff ^^^`.

This is an error from the derivation, written in the postFIxup.

Possibly due to this?
`--replace AC_CHECK_PROGS AC_PATH_PROGS`

Haven't looked further into this other than seeing it fail on my hydra instance, but could use some investigation.
