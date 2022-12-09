From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expressions using `builtins.fromTOML` + `builtins.readFile` can't be evaluated on the installer image.
Date: Fri, 09 Dec 2022 17:34:54 +0000
Message-ID: <175125.c1344578685@nixpkgs.nixlore.dev>
In-Reply-To: <175125@nixpkgs.nixlore.dev>
References: <175125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175125#issuecomment-1344578685
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was probably 24 days ago when I asked for instructions to reproduce this, and I probably built the ISO from master then.

But we're taking this backwards: can you provide instructions to reproduce the issue (at any point in the history, even if it's fixed now)?

Also the OP says containers-imperative is failing but it doesn't seem to have failed [on Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.containers-imperative.x86_64-linux/all?page=12) since before this issue was created.
