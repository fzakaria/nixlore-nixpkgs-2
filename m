From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim master crashes when spawning a process from libuv
Date: Mon, 09 Aug 2021 19:26:41 +0000
Message-ID: <132433.c895481592@nixpkgs.nixlore.dev>
In-Reply-To: <132433@nixpkgs.nixlore.dev>
References: <132433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132433#issuecomment-895481592
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the line was removed precisely because you added it in nixpkgs: it didn't need to be there anymore ^^ 
Note that the flake is kinda best effort, I change it when I detect an issue.

EDIT: it's possible the libuv in the flake doesn't match the one recommended in neovim's build system. I run master and haven't noticed that kind of crash yet
