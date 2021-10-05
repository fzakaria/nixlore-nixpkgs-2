From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim-utils: fix dependency graph
Date: Tue, 05 Oct 2021 03:24:50 +0000
Message-ID: <140118.c934027314@nixpkgs.nixlore.dev>
In-Reply-To: <140118@nixpkgs.nixlore.dev>
References: <140118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140118#issuecomment-934027314
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto the root cause of the "/./." in the path ended up being fixed by https://github.com/nixOS/nixpkgs/commit/761b2c6ff342425388db38b86f1c49cbdb232514#diff-e4b94db9201d58bd9410739dddf92bef74e0b5f5e596c804a84ee7c580ae3f71R9

I just reverted the fix introduced in #138349 and fixed the tests to ensure we do not introduce the issue again.
