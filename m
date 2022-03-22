From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LD_PRELOAD in electron wrapper breaks unwrapped commands called by obsidian.
Date: Tue, 22 Mar 2022 10:21:53 +0000
Message-ID: <165148.c1074991393@nixpkgs.nixlore.dev>
In-Reply-To: <165148@nixpkgs.nixlore.dev>
References: <165148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165148#issuecomment-1074991393
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could consider prepending `git` to `PATH` in the derivation (the start script in the output).

@pbsds can you guesstimate how many percent of obsidian users have obsidian-git plugin installed?
