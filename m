From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: revert "do not install sys-include headers for cross-compilers."
Date: Sun, 30 Jul 2023 06:27:50 +0000
Message-ID: <245550.c1657056753@nixpkgs.nixlore.dev>
In-Reply-To: <245550@nixpkgs.nixlore.dev>
References: <245550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245550#issuecomment-1657056753
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused bootstrap failure on `aarch64-linux`: https://github.com/NixOS/nixpkgs/issues/246147 .Looks like it exposed use of old `libgcc` against new `libstdc++` headers.
