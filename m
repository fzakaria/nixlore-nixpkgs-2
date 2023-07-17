From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: fix desktop icon passthrough
Date: Mon, 17 Jul 2023 13:14:48 +0000
Message-ID: <243971.c1638119872@nixpkgs.nixlore.dev>
In-Reply-To: <243971@nixpkgs.nixlore.dev>
References: <243971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243971#issuecomment-1638119872
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before this PR, I had `warning: skipping dangling symlink '/tmp/nix-322420-1/share/pixmaps/nvim-qt.png'` and no icon in rofi. After this PR the message disappeared and rofi displays the icon fine. Thanks !
