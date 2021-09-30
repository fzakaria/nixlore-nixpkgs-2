From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim 0.5.0 fails to build
Date: Thu, 30 Sep 2021 16:24:14 +0000
Message-ID: <137829.c931475197@nixpkgs.nixlore.dev>
In-Reply-To: <137829@nixpkgs.nixlore.dev>
References: <137829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137829#issuecomment-931475197
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using `neovim` from `home-manager`, this might be the culprit.

I am modifying the `neovim` package by using the following snippet, nothing more:

```
programs.neovim = {
  enable      = true;
  package = pkgs.unstable.neovim;
}
```
