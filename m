From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ell: 0.38 -> 0.40, iwd: 1.12 -> 1.14, ofono: 1.31 -> 1.32
Date: Fri, 14 May 2021 13:23:53 +0000
Message-ID: <122881.c841241495@nixpkgs.nixlore.dev>
In-Reply-To: <122881@nixpkgs.nixlore.dev>
References: <122881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122881#issuecomment-841241495
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar As currently done in upstream, even with `--enable-external-ell` it expects to build `ell/useful.h` (at least as far as I understand the makefile). I'll keep an eye on it when bumping in the future to see if it's fixed.
