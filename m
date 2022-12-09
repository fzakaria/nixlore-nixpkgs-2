From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expressions using `builtins.fromTOML` + `builtins.readFile` can't be evaluated on the installer image.
Date: Fri, 09 Dec 2022 19:17:29 +0000
Message-ID: <175125.c1344674089@nixpkgs.nixlore.dev>
In-Reply-To: <175125@nixpkgs.nixlore.dev>
References: <175125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175125#issuecomment-1344674089
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also the OP says containers-imperative is failing but it doesn't seem to have failed [on Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.containers-imperative.x86_64-linux/all?page=12) since before this issue was created.

Yeah, ack... weird for sure.

@alyssais, do you happen to remember the circumstances surrounding this failure -- maybe it was unrelated to this (since it's not failing on Hydra)?
