From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change owner of and update vimPlugins.nerdtree-git-plugin: init at 2020-09-11
Date: Mon, 02 Nov 2020 21:16:28 +0000
Message-ID: <97985.c720729113@nixpkgs.nixlore.dev>
In-Reply-To: <97985@nixpkgs.nixlore.dev>
References: <97985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97985#issuecomment-720729113
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilkecan Why do you think it’s incompatible? Works for me:
![2020-11-02 23-08-36](https://user-images.githubusercontent.com/799353/97919533-98a5ca00-1d60-11eb-91b9-509a216ddfb5.png)
My Neovim config (specific commit) with a pick of `release-20.09` branch: https://github.com/unclechu/neovimrc/commit/0212fda3509592d4ee10b166c13eff3070d68da2
Command I used to run my Neovim setup to test it:
``` sh
nix-shell -E '(import <nixpkgs> {}).mkShell {buildInputs=[(import nix/apps/neovim.nix {})];}' --run nvim
```
