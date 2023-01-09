From: "JoshVanL" <JoshVanL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dapr-cli: adds version information with build flags
Date: Mon, 09 Jan 2023 16:15:17 +0000
Message-ID: <209897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209897
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds version information to build flags so that `dapr version ` outputs the current version:

```bash
[nix-shell:~/.cache/nixpkgs-review/rev-95abc8a503a008088ab2f5d218a479b66681fae6]$ ./results/dapr-cli/bin/dapr version
CLI version: 1.8.1
Runtime version: n/a
```

See [here](https://github.com/dapr/cli/blob/c1f9627ed66f0c1da05a8f875d8ba79409223b86/Makefile#L99) how dapr is doing this upstream.

Also adds myself as a maintainer.

@lucperkins

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209897
base-commit: 9ede79d58b475acfbcca7700fb3a9077a98700c8
