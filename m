From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: Install shell completion files
Date: Sat, 04 Mar 2023 18:47:12 +0000
Message-ID: <219533.c1454838561@nixpkgs.nixlore.dev>
In-Reply-To: <219533@nixpkgs.nixlore.dev>
References: <219533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219533#issuecomment-1454838561
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried what you did some time ago, and if i recall currently, it didn't work.

What exactly did you try? And with which shell? Because only bash and zsh have completions, bash has both completion and keybindings, and fish has only keybinds... Indeed upstream's available features are a bit of a mess.

I opened this PR mostly for zsh completion which was totally missing, and went ahead and tried to put some order in the `postInstall` script. I pushed something that you might prefer, that hopefully will pass CI.
