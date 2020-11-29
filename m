From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 20.5.2.7 -> 20.11.4.13
Date: Sun, 29 Nov 2020 12:02:04 +0000
Message-ID: <105224.c735382911@nixpkgs.nixlore.dev>
In-Reply-To: <105224@nixpkgs.nixlore.dev>
References: <105224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105224#issuecomment-735382911
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schneefux You should be able to `git fetch https://github.com/NixOS/nixpkgs.git eb960b541dfc9a18a4bb4fd7b8a09757e97d14fe && git cherry-pick eb960b541dfc9a18a4bb4fd7b8a09757e97d14fe`.

You'll also want to rebase on master, since it now has my change to use system LLVM instead of the bundled one, which should make it build (much) faster. I'll rebuild once you've pushed up a new branch :)
