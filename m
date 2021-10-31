From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evaluation error blocking nixos-unstable
Date: Sun, 31 Oct 2021 05:52:03 +0000
Message-ID: <143937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143937
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An eval error is failing hydra evals of nixos-unstable (trunk-combined), preventing channel updates:

https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors

The last successful eval was 2 days ago, on commit 2deb07f3ac4eeb5de1c12c4ba2911a2eb1f6ed61

The error is masked by a Hydra bug (https://github.com/NixOS/hydra/issues/822) so the only error message we get is

```
error: unexpected EOF reading a line
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143937
