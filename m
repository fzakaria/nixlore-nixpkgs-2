From: "larsmoil" <larsmoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build `darwin.diskdev_cmds` on M1 macbook
Date: Tue, 11 Jan 2022 18:06:32 +0000
Message-ID: <145168.c1010225887@nixpkgs.nixlore.dev>
In-Reply-To: <145168@nixpkgs.nixlore.dev>
References: <145168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145168#issuecomment-1010225887
X-GitHub-Login: larsmoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also getting this error when building `zsh` today. I think it worked yesterday or the day before that.

MacBook Pro (16-inch, 2021)
Apple M1 Max

```
➜ nix-shell -p nix-info --run "nix-info -m"
these 8 paths will be fetched (1.56 MiB download, 10.78 MiB unpacked):
  /nix/store/2f53jdwwzf44qbprhdgyaix9f56id1bd-bash-interactive-5.1-p12-man
  /nix/store/9ab5gwwln7w9px3hf9v6a797gqjp0vdr-bash-interactive-5.1-p12-info
  /nix/store/a1zqp4g9ifihbb7p62mhpagj3ycxp7fi-readline-8.1p0
  /nix/store/a4wap7h5rac6ax8m078nps34yry9421i-DarwinTools-1
  /nix/store/k4ns86kq5aaizb1c5qz8m33sqa30v1fi-bash-interactive-5.1-p12-doc
  /nix/store/pcw8i8yc9kg4hq8dkl40kdi90pzzc3vi-nix-info
  /nix/store/q11z0ngvk4mafda5mpzxlqlb3k2v5wc1-bash-interactive-5.1-p12-dev
  /nix/store/yp732y44ax2z6p3i7w8pl3kx11x038da-bash-interactive-5.1-p12
copying path '/nix/store/k4ns86kq5aaizb1c5qz8m33sqa30v1fi-bash-interactive-5.1-p12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/a4wap7h5rac6ax8m078nps34yry9421i-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/9ab5gwwln7w9px3hf9v6a797gqjp0vdr-bash-interactive-5.1-p12-info' from 'https://cache.nixos.org'...
copying path '/nix/store/2f53jdwwzf44qbprhdgyaix9f56id1bd-bash-interactive-5.1-p12-man' from 'https://cache.nixos.org'...
copying path '/nix/store/pcw8i8yc9kg4hq8dkl40kdi90pzzc3vi-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/a1zqp4g9ifihbb7p62mhpagj3ycxp7fi-readline-8.1p0' from 'https://cache.nixos.org'...
copying path '/nix/store/yp732y44ax2z6p3i7w8pl3kx11x038da-bash-interactive-5.1-p12' from 'https://cache.nixos.org'...
copying path '/nix/store/q11z0ngvk4mafda5mpzxlqlb3k2v5wc1-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixpkgs-22.05pre343295.adf7f03d3bf"`
 - channels(lars-olofmoilanen): `"home-manager, nixpkgs-22.05pre345162.81f05d871fa"`
 - nixpkgs: `/Users/lars-olofmoilanen/.nix-defexpr/channels/nixpkgs`
```
