From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: add package tests
Date: Sat, 18 Dec 2021 23:06:33 +0000
Message-ID: <151237.c997297441@nixpkgs.nixlore.dev>
In-Reply-To: <151237@nixpkgs.nixlore.dev>
References: <151237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151237#issuecomment-997297441
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ./build/exec/packageTest: line 7: zsh: command not found

zsh is expected by idris2 at runtime in darwin environments but nix on darwin doesn't provide it by default.
