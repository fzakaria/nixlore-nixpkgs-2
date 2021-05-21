From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovimUtils: pass plugin config with plugin
Date: Fri, 21 May 2021 15:45:42 +0000
Message-ID: <120445.c846048165@nixpkgs.nixlore.dev>
In-Reply-To: <120445@nixpkgs.nixlore.dev>
References: <120445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120445#issuecomment-846048165
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I consider this complete. I've added one basic neovim test. The goal is to ease the generation of project-specific vimrc.

home-manager has some neat neovim tests that I would like to (partially) move to nixpkgs because otherwise bugs are detected too late. This will be my next step (see https://github.com/NixOS/nixpkgs/issues/119474).
