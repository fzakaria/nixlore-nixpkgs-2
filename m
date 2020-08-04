From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Tue, 04 Aug 2020 17:52:09 +0000
Message-ID: <94637.c668738233@nixpkgs.nixlore.dev>
In-Reply-To: <94637@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#issuecomment-668738233
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing that is currently failing:

- [ ] `/nix/store/6s7nbin6khpmc6f6nwvcxl3m3h48c3fn-binutils-wrapper-2.31.1/bin/ld: line 207: /nix/store/7gmqwn05rw84kx06wyqhg7ciyn34j0qa-binutils-2.31.1/bin/ld: No such file or directory` - seems like binutils aren't present, preventing `native-compile` from working properly (it compiles to .elc regardless)
