From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains intellij does not automatically restart if there is no python in path
Date: Thu, 25 May 2023 19:48:07 +0000
Message-ID: <232654.c1563424448@nixpkgs.nixlore.dev>
In-Reply-To: <232654@nixpkgs.nixlore.dev>
References: <232654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232654#issuecomment-1563424448
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this affects the other JetBrains IDEs as well.  Adding `python3` to the [`lib.makeBinPath` call](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/jetbrains/linux.nix#L74) solves this problem.

I'll open a PR for it shortly.
