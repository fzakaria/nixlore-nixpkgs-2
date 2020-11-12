From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: add MinGW-w64 support
Date: Thu, 12 Nov 2020 05:37:11 +0000
Message-ID: <103358.c725849941@nixpkgs.nixlore.dev>
In-Reply-To: <103358@nixpkgs.nixlore.dev>
References: <103358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103358#issuecomment-725849941
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik @7c6f434c Oh wait, it looks like this bug was already fixed in https://github.com/bminor/binutils-gdb/commit/70cf683455e1a3429d517a2e25a36c438474cfde and is available starting in binutils 2.34. Should we wait until at least binutils 2.34  is [submitted to nixpkgs](https://github.com/NixOS/nixpkgs/pull/89793) to complete this PR?
