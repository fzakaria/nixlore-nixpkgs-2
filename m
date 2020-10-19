From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ytop: Add "ytop" to ytop's error message
Date: Mon, 19 Oct 2020 22:24:53 +0000
Message-ID: <101098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101098
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, running `nixos-rebuild` gives an obscure error:

```
$ nixos-rebuild switch
building Nix...
building the system configuration...
error: Abandoned by upstream. Consider switching to bottom instead
(use '--show-trace' to show detailed location information)
```

(And `--show-trace` adds no useful information.)

The error message doesn't indicate that `ytop` is what's causing the problem.
By adding `ytop` to the error message, configurations that still reference `ytop` will be easier to debug and fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101098
base-commit: fba7eaeb63377bfebbadc38bc945ed95838edf3a
