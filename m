From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Fri, 06 Aug 2021 12:32:01 +0000
Message-ID: <132617.c894227888@nixpkgs.nixlore.dev>
In-Reply-To: <132617@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#issuecomment-894227888
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to take a look at https://github.com/numtide/devshell/blob/master/nix/mkNakedShell.nix

It goes a step further by removing unnecessary noise in the environment, and also allows to `nix-build` the shell. Right now it expects to take a script that defines the rest of the environment, but it could be modified to use a buildEnv.
