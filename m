From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] firefox: 85.0.2 -> 86.0; firefox-esr: 78.7.1esr -> 78.8.0esr; rust-cbindgen: 0.15.0 -> 0.17.0
Date: Tue, 23 Feb 2021 17:37:02 +0000
Message-ID: <114152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114152
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://www.mozilla.org/en-US/firefox/78.8.0/releasenotes/
https://www.mozilla.org/en-US/firefox/86.0/releasenotes/

###### Things done

- [x] Completed nixos tests
  ```
  /nix/store/jrn3a8f2njgdx9wkpb37p1mqb1dfdqxn-vm-test-run-firefox (86.0)
  /nix/store/ixbpnv9yk8xs0x5nb6m8swj13nad66hf-vm-test-run-firefox (78.8.0esr)
  ```
- [ ] Tested on aarch64
- [ ] Tested on x86_64 X11
- [x] Tested on x86_64 Wayland

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114152
base-commit: dda48309c9aa13b6be4e15f6534e5b3193c5ce11
