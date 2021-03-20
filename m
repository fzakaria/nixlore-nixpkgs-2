From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less.nix: fix escape
Date: Sat, 20 Mar 2021 22:23:37 +0000
Message-ID: <117066.c803472122@nixpkgs.nixlore.dev>
In-Reply-To: <117066@nixpkgs.nixlore.dev>
References: <117066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117066#issuecomment-803472122
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That raises the question: when are those `example`s from `mkOption` evaluated?
I expected they are used to produce the documentation, but this bug proves that they are never evaluated (the evaluation fails because there is in fact no `my-configs` in `pkgs`)
Should they be removed?
Just for code brevity.
There are 10000s lines of them
