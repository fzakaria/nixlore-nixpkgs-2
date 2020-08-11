From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim_configurable: feature request: Install plugins only for (or not for) certain users
Date: Tue, 11 Aug 2020 02:45:28 +0000
Message-ID: <95128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95128
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One can, and I do, use `vim_configurable` to declare in my NixOS configuration what Vim plugins I want.  However, the same configuration of `vim_configurable` is available via `environment.systemPackages` for all users, and its plugins are loaded for all users, including if I log in as root and run Vim to edit root-owned files.  I install various plugins for development use that root does not need and, optimally, should not be running.  Would it be feasible to include an option in the configuration of `vim_configurable` to restrict given plugins to given users, or simply to non-root users?  I know nothing of the internals of `vim_configurable` and am unlikely to do this work myself, for which I apologize.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95128
