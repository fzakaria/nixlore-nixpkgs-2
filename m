From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Short-timed periodic freezes in Firefox
Date: Sat, 05 Dec 2020 20:48:39 +0000
Message-ID: <106018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106018
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Firefox is experiencing short-timed (~ 1 sec) periodic freezes in some situations.

**To Reproduce**
Steps to reproduce the behavior:
There are different ways to get the freezes, but the easiest is:
1. Open Firefox
2. Open the settings page
3. Scroll-up and down continuously.
4. Every few seconds, the scrolling freezes for around one second.

**Additional context**
Using `firefox` package in 20.09.

**Notify maintainers**
@andir

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 20.09.2152.e34208e1003 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106018
