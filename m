From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add init.lua support to neovim
Date: Fri, 24 Mar 2023 15:58:15 +0000
Message-ID: <211998.c1483040820@nixpkgs.nixlore.dev>
In-Reply-To: <211998@nixpkgs.nixlore.dev>
References: <211998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211998#issuecomment-1483040820
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at all-packages.nix and found that there are two wrappers `wrapNeovim` (which is also exposed as `neovim.override`) and `wrapNeovimUnstable`. I had just assumed that this issue was about `neovim.override` and did not know that there was another wrapper.  I concluded that this issue is about the `wrapNeovimUnstable` function and have created a PR.
