From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim setup broken on unstable
Date: Tue, 11 Jan 2022 13:40:40 +0000
Message-ID: <154299.c1009974704@nixpkgs.nixlore.dev>
In-Reply-To: <154299@nixpkgs.nixlore.dev>
References: <154299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154299#issuecomment-1009974704
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at the end of a failed build, there is a recommandation like "run nix log /nix/store/p370qschm8l712g0llps4dnwxanlmany-nvim.drv to see the full output". Run that command and paste it somewhere, it may help you find the issue. I myself dont use any remote plugin .

There is one test for remote plugins "test_nvim_with_remote_plugin" so maybe you can adapt it with ncm2 until you trigger the bug.
In a nixpkgs checkout, run `nix-build -A neovim.tests` to run the tests
