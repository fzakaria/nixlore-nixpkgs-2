From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.poetry: fix thread crashes in tests on aarch64-darwin
Date: Sun, 23 Oct 2022 16:58:42 +0000
Message-ID: <197087.c1288154390@nixpkgs.nixlore.dev>
In-Reply-To: <197087@nixpkgs.nixlore.dev>
References: <197087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197087#issuecomment-1288154390
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also addressed by https://github.com/NixOS/nixpkgs/pull/194308, which merged into `master` yesterday. (I'm not against using `noproxy` but thought I'd mention that it might not be necessary anymore.)
