From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [20.09] firefox: 85.0.1 -> 86.0; nss_latest: 3.56 -> 3.61; rust-cbindgen_latest: rename from rust-cbindgen_0_15; 0.15.0 -> 0.17.0
Date: Sat, 27 Feb 2021 13:03:52 +0000
Message-ID: <114560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114560
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://www.mozilla.org/en-US/firefox/86.0/releasenotes/

ESR has already been pushed to 20.09 in fbc078d2451d67b3091ead72ddece78a3d48c226. Thanks @vcunat!

Renames `rust-cbindgen_0_15` to `rust-cbindgen_latest`, as is already the case with nss. Firefox is the sole consumer in nixpkgs, so this should be fine and better maintainable.

###### Things done

- [x] Completed nixos tests
- [ ] Tested on aarch64
- [x] Tested on x86_64 X11
- [x] Tested on x86_64 Wayland(cherry picked from commit c76ad6f1af6ad2b24b00c71c097215afe666d302)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114560
base-commit: 894b7be470e0f364ceac3025ac45402fefade95c
