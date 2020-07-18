From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Sat, 18 Jul 2020 20:33:19 +0000
Message-ID: <93365.c660538515@nixpkgs.nixlore.dev>
In-Reply-To: <93365@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#issuecomment-660538515
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback @Ma27 I ended up hacking with
```bash
nix-shell -I nixpkgs=/home/fmzakari/Development/nixpkgs -p spacevim --pure
```
not sure if that's the best workflow but at least better than going through the builder manually!

I added the additional binaries fzf, git & ripgrep like you've mentioned by running it in pure.
