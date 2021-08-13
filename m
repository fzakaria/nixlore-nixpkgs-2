From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: fix plenary rockspec
Date: Fri, 13 Aug 2021 22:11:56 +0000
Message-ID: <133785.c898745681@nixpkgs.nixlore.dev>
In-Reply-To: <133785@nixpkgs.nixlore.dev>
References: <133785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133785#issuecomment-898745681
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so what happened I think is that I updated (due to some merge conflicts) the `src` of plenary.nvim but the referenced rockspec was not in sync. I've uploaded to luarocks the new rockspec so an update-luarocks-packages should fix it. update-luarocks-packages is conceived to work with luarocks.org registered packages. I am working towards a solution that works with rockspecs from a git repo so that it works the way current vim plugins work.
