From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: fix crosscompilation for 16.x
Date: Sun, 25 Jun 2023 11:14:54 +0000
Message-ID: <238597.c1606042292@nixpkgs.nixlore.dev>
In-Reply-To: <238597@nixpkgs.nixlore.dev>
References: <238597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238597#issuecomment-1606042292
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `pkgsStatic.llvmPackages_15.clang-unwrapped` is still broken with trouble executing `clang-tblgen`. Seems it also doesn't work for 15, will need some investigation. It definitely used to work for `llvmPackages_11`.
