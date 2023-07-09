From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maestral: enable darwin support
Date: Sun, 09 Jul 2023 16:28:05 +0000
Message-ID: <235871.c1627765013@nixpkgs.nixlore.dev>
In-Reply-To: <235871@nixpkgs.nixlore.dev>
References: <235871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235871#issuecomment-1627765013
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium The nixosTest seems to work for me locally (just getting a trace warning):
```
$ nix-build . -A nixosTests.maestral
trace: warning: Module argument `nodes.cli.config` is deprecated. Use `nodes.cli` instead.
/nix/store/lfbd24ydkjksjw6ma7ic83xmqchxyflz-vm-test-run-maestral
```

EDIT: It doesn't seem to work always, running with `--check` sometimes fails and sometimes passes the test.
