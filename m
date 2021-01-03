From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/workflows/manual-{nixos,nixpkgs}.yml: fix restrict eval
Date: Sun, 03 Jan 2021 01:52:02 +0000
Message-ID: <108280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108280
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/runs/1638075046?check_suite_focus=true#step:5:6

```
error: access to path '/home/runner/work/nixpkgs/nixpkgs/nixos/release.nix' is forbidden in restricted mode
```

@Mic92 Does this still work how you intended? https://github.com/NixOS/nixpkgs/pull/106036#issuecomment-739464756

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108280
base-commit: c1149a77c1446fdcbdae5f2135dc40124a1afb8f
