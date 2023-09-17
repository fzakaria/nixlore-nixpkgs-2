From: "tmpm697" <tmpm697@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flags should be appended to `atuin zsh init`?
Date: Sun, 17 Sep 2023 14:57:07 +0000
Message-ID: <255699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255699
X-GitHub-Login: tmpm697
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

under hm, having this `flags = ["--disable-up-arrow"]` in `~/.config/atuin/config.toml` doesn't work, it should be appended to `atuin init zsh` like below:
```
eval "$(/nix/store/9qy769z886v2yb5xqhfdfg057bcjppd9-atuin-16.0.0/bin/atuin init zsh --disable-up-arrow)"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255699
