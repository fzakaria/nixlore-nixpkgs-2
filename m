From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.zsh.enableCompletion=true with nix 2.4 results in conflict over completions
Date: Sat, 13 Nov 2021 22:05:40 +0000
Message-ID: <145728.c968154893@nixpkgs.nixlore.dev>
In-Reply-To: <145728@nixpkgs.nixlore.dev>
References: <145728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145728#issuecomment-968154893
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like https://github.com/LnL7/nix-darwin/issues/373 -- seeing as you're on darwin, I think this issue is more appropriate for the `nix-darwin` repo. And indeed, that repo does not have the 2.4 version guard: https://github.com/LnL7/nix-darwin/blob/44da835ac40dab5fd231298b59d83487382d2fab/modules/programs/zsh/default.nix#L103
