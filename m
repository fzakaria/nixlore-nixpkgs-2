From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgs.propagateBuildInputs`: should it be there ?
Date: Tue, 20 Jul 2021 17:02:46 +0000
Message-ID: <130819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130819
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is mysterious `pkgs.propagateBuildInputs`:
```
# nix-instantiate --eval --strict -E '(import <nixpkgs> {}).pkgs.propagateBuildInputs'
<LAMBDA>

# nix-instantiate --eval --strict -E '(import <nixpkgs> {}).pkgs.buildInputs'
error: attribute 'buildInputs' missing, at (string):1:1

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130819
