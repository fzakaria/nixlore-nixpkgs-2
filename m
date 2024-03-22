From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using pkgs.fetchgit with an SSH URL: "error: cannot run ssh: No such file or directory"
Date: Fri, 22 Mar 2024 12:40:08 +0000
Message-ID: <195117.c2015013048@nixpkgs.nixlore.dev>
In-Reply-To: <195117@nixpkgs.nixlore.dev>
References: <195117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195117#issuecomment-2015013048
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered the same error while trying to package a Flutter project with pub2nix. If `builtins.fetchGit` works, then should we try to change all instances of `fetchgit` to that?
