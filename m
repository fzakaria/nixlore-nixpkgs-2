From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_tamarin-prover:_1.4.1_=E2=86=92_1.6.0?=
Date: Sat, 10 Oct 2020 18:32:57 +0000
Message-ID: <100148.c706592491@nixpkgs.nixlore.dev>
In-Reply-To: <100148@nixpkgs.nixlore.dev>
References: <100148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100148#issuecomment-706592491
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl Thanks for this, I owe you one! We actually don't need the `sapic-native.patch` anymore from my understanding, because SAPIC support is provided directly by the new `tamarin-prover-sapic` package (which you've correctly added) which is a port of the ocaml code; the only reason the old patch needed to be updated is because the old code path hasn't been thrown away yet. If you could remove that (and the corresponding stuff to build/install the ocaml code) I think this is otherwise ready!
