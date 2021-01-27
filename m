From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.35.1 -> 0.36.0
Date: Wed, 27 Jan 2021 10:08:22 +0000
Message-ID: <110896.c768178012@nixpkgs.nixlore.dev>
In-Reply-To: <110896@nixpkgs.nixlore.dev>
References: <110896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110896#issuecomment-768178012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110896` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and already failed to build on hydra master:

- ameba: log was empty
- crystal: log was empty
- crystal2nix: log was empty
- icr: log was empty
- oq: log was empty

  2 packages failed to build and are new build failures:

- (crystal_0_36): log was empty
- lucky-cli: log was empty
```
Semantic: instance var doesn't infer type to be nilable if using self.class in call in assign
Semantic: pointer allows using pointer with subclass
Semantic: primitives types pointer of int
Failures:
1) Crystal::Command::FormatCommand formats stdin (bug + show-backtrace)
Error running at_exit handler: Nil assertion failed
make: *** [Makefile:104: compiler_spec] Error 1
```
