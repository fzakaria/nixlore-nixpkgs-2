From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Wed, 27 Dec 2023 17:49:16 +0000
Message-ID: <222907.c1870509665@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#issuecomment-1870509665
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took the liberty of rebasing this PR and fixed the broken test. There is still one broken test https://github.com/NixOS/nixpkgs/issues/209157 but that's either due to neovim or libuv. I have a workaround in my personal config I am hesitant to apply to the tests so it doesn't impact the merge decision.
