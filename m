From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim-plugin-names
Date: Tue, 08 Feb 2022 17:05:03 +0000
Message-ID: <158492.c1032850398@nixpkgs.nixlore.dev>
In-Reply-To: <158492@nixpkgs.nixlore.dev>
References: <158492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158492#issuecomment-1032850398
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like someone else ran the script in the mean time, do you mind doing:

```
git reset HEAD^^ # undo 2 commits
git checkout .       # remove old changes
./pkgs/misc/vim-plugins/update.py --add luochen1990/indent-detector.vim
./pkgs/misc/vim-plugins/update.py --add luochen1990/select-and-search
```

That should create a git commit history which is able to be merged
