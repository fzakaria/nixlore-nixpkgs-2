From: "matta" <matta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: Bad configuration option: gssapikexalgorithms (on Fedora)
Date: Sun, 11 Sep 2022 21:49:01 +0000
Message-ID: <160527.c1243049574@nixpkgs.nixlore.dev>
In-Reply-To: <160527@nixpkgs.nixlore.dev>
References: <160527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160527#issuecomment-1243049574
X-GitHub-Login: matta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this issue still occurs for me when I use `pkgs.gitFull` on Fedora 35, but `pkgs.git` works okay. Baffling behavior for a novice user like me. :-)

Problem is, I do occasionally need `git send-email` so I think I need `pkgs.gitFull` if I'm going to use Nix's git. I worked around this by not using Nix's git, reluctantly.
