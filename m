From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: 8.2.1719 -> 8.2.3455
Date: Sun, 13 Feb 2022 04:13:54 +0000
Message-ID: <159735.c1037750184@nixpkgs.nixlore.dev>
In-Reply-To: <159735@nixpkgs.nixlore.dev>
References: <159735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159735#issuecomment-1037750184
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that when using `:FZF`, color escape sequences would be displayed literally with this Nix-built version. This did not occur when using the prebuilt binaries from upstream. I can't tell if the existing MacVim `8.2.1719` in Nixpkgs has this problem since that doesn't build for me via Nix when using `--system = x86_64-darwin` (on M1 Mac), so I am going to assume that the behavior I observe is my fault (although, Nix-built `vim` and `neovim` actually have this problem for me as well). To anyone who reads this, feel free to take this patch and file a better PR without this problem.
