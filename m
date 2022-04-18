From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[staging]_linux.stdenv:_gcc=5F10_=E2=86=92_gcc?= =?utf-8?q?=5F11?=
Date: Mon, 18 Apr 2022 16:52:45 +0000
Message-ID: <165732.c1101561326@nixpkgs.nixlore.dev>
In-Reply-To: <165732@nixpkgs.nixlore.dev>
References: <165732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165732#issuecomment-1101561326
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change broke dm-tree, jax, optax, https://github.com/NixOS/nixpkgs/issues/169134, https://github.com/NixOS/nixpkgs/issues/169148, flax, tensorflow-datasets, and certainly many many others. What is the plan for doing this migration? How should packages respond when this broke their build?

I suspect the total number of breakages to be in the hundreds.
