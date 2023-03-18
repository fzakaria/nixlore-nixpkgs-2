From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sat, 18 Mar 2023 14:19:42 +0000
Message-ID: <218331.c1474864205@nixpkgs.nixlore.dev>
In-Reply-To: <218331@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#issuecomment-1474864205
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this total time for whole nixpkgs in seconds? 5% increase is a lot. Should we give up on sorting?

Ouch. I didn't realise it was the time for all of nixpkgs. I have removed all sorting and applied a further trick (passing the attribute `outPath` only rather than whole derivations). Let's hope for the best.
