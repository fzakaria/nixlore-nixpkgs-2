From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Tue, 31 Oct 2023 15:15:03 +0000
Message-ID: <242359.c1787426122@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1787426122
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I know what you mean. I'll try it. Can those two commits be in the same Pr?

No, that's the whole point. The mass-rebuild is triggered by the `--disable-libvpl` addition and `--enable-libmfx` configure flag removal.

Given this PR's uncriticality, I'd rather just target staging here.
