From: "polarmutex" <polarmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim wrapper fails to build for some plugins
Date: Sun, 18 Sep 2022 13:27:45 +0000
Message-ID: <189804.c1250287220@nixpkgs.nixlore.dev>
In-Reply-To: <189804@nixpkgs.nixlore.dev>
References: <189804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189804#issuecomment-1250287220
X-GitHub-Login: polarmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A neovim commit broke this, but the commit looks correct and valid, so I still need to track down what needs to be changed in nixpkgs to fix this, any help would be appreciated as I do not fully know the neovim package scripts. Removing the overlay fixes this because the commit that broke is not released. Once the next version of neovim is released, I suspect this issue will be more widespread and can not be fixed unless you do not update neovim

For example, where is makeWrapper defined? I am trying to find what is being executed to generate the rplugin.vim.
