From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Pin zeroconf dependency to 0.31
Date: Mon, 26 Jul 2021 15:14:53 +0000
Message-ID: <131477.c886792057@nixpkgs.nixlore.dev>
In-Reply-To: <131477@nixpkgs.nixlore.dev>
References: <131477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131477#issuecomment-886792057
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git checkout 10bc114e32c42eea5222d7c8434a7a8d02e51d0b` which is the commit that upgraded zeroconf to 0.32.0
then i `nix-build '.' -A calibre`
builds but if i checkout master it does fail

also can be tested by applying the patch with `git apply calibre.patch` on master and `nix-build '.' -A calibre`

edit: not sure what happened but i applied it to a fresh clone and it didn't work so keep it at 0.31
