From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update coc-metals vim plugin
Date: Sun, 12 Jul 2020 22:50:28 +0000
Message-ID: <92993.c657286952@nixpkgs.nixlore.dev>
In-Reply-To: <92993@nixpkgs.nixlore.dev>
References: <92993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92993#issuecomment-657286952
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing the discussion from here: https://github.com/NixOS/nixpkgs/pull/91656#issuecomment-657286681

I did the following on this branch: https://github.com/colemickens/nixpkgs/commits/vim-coc-metal

* manually remove coc-metal on the old owner (from both generated.nix and vim-plugin-names)
* `./update.py --add scalameta/coc-metals`

For reference:

```
> ./update.py --add scalameta/coc-metals
598 plugins were checked
updated generated.nix
committing to nixpkgs "vimPlugins: update"
prefetch scalameta/coc-metals
unpacking...
[0.2 MiB DL]
path is '/nix/store/jcaikf5ys36ffbblwbslgm9iil557s7h-630450a7cd1e777ddf1392e672838de2e2965b7c.tar.gz'
599 plugins were checked
updated generated.nix
prefetch scalameta/coc-metals
unpacking...
[0.2 MiB DL]
path is '/nix/store/jcaikf5ys36ffbblwbslgm9iil557s7h-630450a7cd1e777ddf1392e672838de2e2965b7c.tar.gz'
committing to nixpkgs "vimPlugins.coc-metals: init at 2020-07-09"
```
