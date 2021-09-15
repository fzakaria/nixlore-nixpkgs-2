From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vim remove share/runtime/NAME prefix from the installed folder
Date: Wed, 15 Sep 2021 20:05:56 +0000
Message-ID: <136429.c920338622@nixpkgs.nixlore.dev>
In-Reply-To: <136429@nixpkgs.nixlore.dev>
References: <136429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136429#issuecomment-920338622
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't referring to nix-env specifically, though. In my case, it's Home Manager.

But that aside, I guess the next ideal solution for me personally would be to create a packdir and link to it in `~/.vim/pack`. I'm currently thinking of making changes in Nixpkgs to expose the following code that creates a packdir from Nix packages:

https://github.com/NixOS/nixpkgs/blob/7eca001510c6bb8d7bd3330a721c406939e5f146/pkgs/misc/vim-plugins/vim-utils.nix#L235-L242
