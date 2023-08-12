From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CoqIDE broken
Date: Sat, 12 Aug 2023 12:12:19 +0000
Message-ID: <248714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248714
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

CoqIDE will not start. Instead I am greeted with a popup box: "Failed to load coqidetop. Reset the preference to default ?". I can say `yes` or `no`. Either option loops back to the same popup box.

### Steps To Reproduce

`nix run nixpkgs#coqPackages.coqide` on x8664-linux with nix installed.

### Expected behavior

CoqIDE to start

(edited to reflect proper command invocation)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248714
