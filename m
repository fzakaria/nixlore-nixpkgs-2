From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lens-vim: init at 2020-04-24
Date: Fri, 04 Dec 2020 07:54:55 +0000
Message-ID: <105810.c738627831@nixpkgs.nixlore.dev>
In-Reply-To: <105810@nixpkgs.nixlore.dev>
References: <105810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105810#issuecomment-738627831
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it feels like something wrong with: "jpalardy/vim-slime", but the repo is there, not really obvious what could that be.

--

so i removed "jpalardy/vim-slime", generated a file and added it back in both `vim-plugin-names` and `generated.nix`.
```console
❯ GITHUB_API_TOKEN= ./update.py --proc 10 --add "camspiers/lens.vim"                                               <<<
653 plugins were checked
updated generated.nix
committing to nixpkgs "vimPlugins: update"

654 plugins were checked
updated generated.nix
prefetch camspiers/lens.vim
unpacking...
[0.0 MiB DL]
path is '/nix/store/33mjq6j1qarm7pyx4xi8hwnr00hxzggh-868b195be3cc3000d1d3f875ee0a52a11972e5b9.tar.gz'
committing to nixpkgs "vimPlugins.lens-vim: init at 2020-04-24"
```
