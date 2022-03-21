From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LD_PRELOAD in electron wrapper breaks unwrapped commands called by obsidian.
Date: Mon, 21 Mar 2022 19:11:32 +0000
Message-ID: <165148.c1074312399@nixpkgs.nixlore.dev>
In-Reply-To: <165148@nixpkgs.nixlore.dev>
References: <165148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165148#issuecomment-1074312399
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does work, although I'd prefer not to install git with `nix-env` on manjaro. I have other workaround that i use, i simply wanted to report how `libXss.so` seem to break subcommands.
