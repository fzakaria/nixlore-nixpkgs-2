From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `programs.bash.undistractMe.enable = true;` doesn't do anything
Date: Tue, 12 Oct 2021 06:28:53 +0000
Message-ID: <141332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141332
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I've set the above, but commands like `sleep 11` don't trigger any kind of notification. The documentation also doesn't mention what form these notifications should take.

**Steps To Reproduce**

1. Set `programs.bash.undistractMe.enable = true;` in /etc/nixos/configuration.nix
2. `sudo nixos-rebuild switch`
3. Open a terminal
4. Run `sleep 11`

**Expected behavior**

Some kind of notification should show after exceeding the default 10s timeout.

**`nix-env --version` output**

nix-env (Nix) 2.3.15

**Additional context**

I'm running GNU Bash 4.4.23 in kitty 0.20.3, using a heavily customized [~/.bashrc](https://gitlab.com/victor-engmark/tilde/-/blob/c833930388b5511a9c94dd1ada83edb4edec8be5/.bashrc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141332
