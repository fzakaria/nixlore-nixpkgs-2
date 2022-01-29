From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] very WIP solo5: 0.6.9 -> 0.7.0
Date: Sat, 29 Jan 2022 20:45:41 +0000
Message-ID: <153204.c1024983286@nixpkgs.nixlore.dev>
In-Reply-To: <153204@nixpkgs.nixlore.dev>
References: <153204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153204#issuecomment-1024983286
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, it would be nice to provide a basic libc for linking with Solo5 unikernels.

Upstream was adamant that there is no such thing, but I believe there is a subset of one bundled with `ocaml-freestanding`. I guess we could we could use that as libc if we're able to untangle the builds sufficiently…
