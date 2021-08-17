From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install jdk in nixos/nix docker, selector 'jdk*' matches not derivations
Date: Tue, 17 Aug 2021 18:00:53 +0000
Message-ID: <133786.c900515714@nixpkgs.nixlore.dev>
In-Reply-To: <133786@nixpkgs.nixlore.dev>
References: <133786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133786#issuecomment-900515714
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sure,  will this suffice?

```bash
+ nix-env -i vim
installing 'vim-8.2.2567'
these paths will be fetched (7.61 MiB download, 35.88 MiB unpacked):
  /nix/store/0dcf13hhk1kl9i0gcq7yjp8p9cp166n4-vim-8.2.2567
  /nix/store/1838raw4b33pbry9m3c4mwrfigzbkf6r-gawk-5.1.0
copying path '/nix/store/1838raw4b33pbry9m3c4mwrfigzbkf6r-gawk-5.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0dcf13hhk1kl9i0gcq7yjp8p9cp166n4-vim-8.2.2567' from 'https://cache.nixos.org'...
building '/nix/store/ra3vm69w7x99a3mzi0phpag8ib2877xd-user-environment.drv'...
created 430 symlinks in user environment
+ nix-env -i jdk8
error: selector 'jdk8' matches no derivations
FATAL:   While performing build: while running engine: exit status 1
```
vim works nicely, but jdk8 fails.
