From: "goodlyrottenapple" <goodlyrottenapple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run `nixosTests` on darwin
Date: Tue, 17 Jan 2023 15:53:49 +0000
Message-ID: <193336.c1385638119@nixpkgs.nixlore.dev>
In-Reply-To: <193336@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336#issuecomment-1385638119
X-GitHub-Login: goodlyrottenapple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriella439 I tried building your example flake on an M1 but getting the following error:

```bash
nix build .#checks.aarch64-darwin.default                               
error: a 'aarch64-darwin' with features {hvf, nixos-test} is required to build '/nix/store/icqc6g8lf1f1lnl1dzipfaw5rlmp4vsx-vm-test-run-test.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
```
(currently on macOS 12.4)

Is there any other setup necessary to get `hvf` working?
