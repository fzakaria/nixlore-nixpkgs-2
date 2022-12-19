From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] POC: devShell interface
Date: Mon, 19 Dec 2022 19:43:08 +0000
Message-ID: <206728.c1358168154@nixpkgs.nixlore.dev>
In-Reply-To: <206728@nixpkgs.nixlore.dev>
References: <206728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206728#issuecomment-1358168154
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying from https://github.com/NixOS/nix/issues/7468#issuecomment-1357789771

> It's possible that we need to mimic the flakes API here and do a passthru.devShells instead, where perhaps the default is a builtin attribute guaranteeing us a replica of the derivations build enviroment, but users can add others for various purposes?

I.e.:

- `pkg.devShells.default` instead of the so far proposed `pkg.devShell`
