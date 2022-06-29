From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gitignoreSource` fails with `nix/master` with flakes due to "The path ~/.gitconfig can not be resolved in pure mode"
Date: Wed, 29 Jun 2022 13:39:15 +0000
Message-ID: <179172.c1169993851@nixpkgs.nixlore.dev>
In-Reply-To: <179172@nixpkgs.nixlore.dev>
References: <179172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179172#issuecomment-1169993851
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps if there was a way to check whether or not we are in pure eval mode

Technically `builtins ? currentSystem` will give you that (there's even a `inPureEvalMode` function in nixpkgs that does just that)
