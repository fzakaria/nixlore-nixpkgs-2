From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cypress: 10.3.1 -> 10.8.0
Date: Wed, 14 Sep 2022 19:04:29 +0000
Message-ID: <191199.c1247186439@nixpkgs.nixlore.dev>
In-Reply-To: <191199@nixpkgs.nixlore.dev>
References: <191199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191199#issuecomment-1247186439
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are plenty of examples of packages (such as `neovim`) which do not have symlinks in their output for that package name:

```bash
❯ nix build nixpkgs#neovim

❯ ls result/bin/
nvim  nvim-python3  nvim-ruby
```

I do not think this change is necessary for this package upgrade.
