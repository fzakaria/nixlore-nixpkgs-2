From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Sun, 20 Mar 2022 03:19:22 +0000
Message-ID: <147658.c1073157698@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-1073157698
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe it's those treesitter libraries that are wrongly packaged out of nixpkgs and need fixing instead of adding hacks on a fine setup.

I think a lot of them are written in c++. But I also don't use treesitter plugins. And using the nixpkgs version was never an issue. 

Distributing binary packages without a holistic control over the system is why we are here.
