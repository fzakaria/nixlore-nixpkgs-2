From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make slstatus able to patch from diff
Date: Wed, 30 Sep 2020 13:00:35 +0000
Message-ID: <96675.c701375065@nixpkgs.nixlore.dev>
In-Reply-To: <96675@nixpkgs.nixlore.dev>
References: <96675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96675#issuecomment-701375065
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't be afraid of failure, just try it out. A good first pointer would be the [quick start guide](https://nixos.org/manual/nixpkgs/stable/#chap-quick-start).

In a nutshell, you have to clone the `nixpkgs` repository locally and modify it within the git branch you want to submit as a Pull Request. After introducing your changes, you can build the modified `slstatus` package from within the cloned `nixpkgs` directory via `nix-build -A slstatus`. The `results` symlink should point to the created `slstatus` package with a `bin` sub-directory containing the executable.
