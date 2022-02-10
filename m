From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/plasma5: 5.23.5 -> 5.24.0
Date: Thu, 10 Feb 2022 12:53:40 +0000
Message-ID: <158716.c1034887856@nixpkgs.nixlore.dev>
In-Reply-To: <158716@nixpkgs.nixlore.dev>
References: <158716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158716#issuecomment-1034887856
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CaptainSpof the way I test those things here are with flake-utils-plus, it has a neat feature which allows you to apply arbitrary `patches` on top of any nixpkgs you want. So, it's just a matter of dropping the patch for both PRs on it, and it merges without conflicts. It should also work if you do this manually, by fetching the patches for the PRs from github (e.g. `curl -L https://github.com/NixOS/nixpkgs/pull/154285.patch -o patches/154285.patch`), and then `git apply` it on your `nixpkgs`.
