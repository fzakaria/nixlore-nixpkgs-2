From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add ldflag for treesitter plugins requiring libstdc++
Date: Wed, 26 Jan 2022 16:26:50 +0000
Message-ID: <155688.c1022367582@nixpkgs.nixlore.dev>
In-Reply-To: <155688@nixpkgs.nixlore.dev>
References: <155688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155688#issuecomment-1022367582
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin builds don't get kicked off for ofborg normally, unless you're added to a trusted user list (this may have changed). But the reasoning was that darwin builds can't be properly sandboxed.

Example PR with x86_64-linux, aarch64-darwin, and aarch64-linux are kicked off: https://github.com/NixOS/nixpkgs/pull/156836
