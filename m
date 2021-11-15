From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandoc: allow makewhatis(8) to index the nix store
Date: Mon, 15 Nov 2021 16:18:12 +0000
Message-ID: <146119.c969074104@nixpkgs.nixlore.dev>
In-Reply-To: <146119@nixpkgs.nixlore.dev>
References: <146119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146119#issuecomment-969074104
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already reviewed at [#146119](https://github.com/NixOS/nixpkgs/pull/139333), very unintrusive change.

- [x] Tested reverse dependencies on `x86_64-linux`
- [x] Tested `mandoc` on `x86_64-darwin` as well as all direct reverse dependencies (`netbsd` packages used in `unixtools`)
