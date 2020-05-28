From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: direnv tries to run bash from $PATH
Date: Thu, 28 May 2020 21:53:30 +0000
Message-ID: <89129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89129
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Installing direnv without having bash in `$PATH` makes the shell throw errors on every command

**To Reproduce**
Steps to reproduce the behavior:
1. No `bash` executable in `$PATH`
2. `nix-env -i direnv`
3. Do anything in the shell

**Expected behavior**
Direnv works regardless of presence of `bash` in `$PATH`.

**Notify maintainers**
@zimbatm 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84-microsoft-standard, Alpine Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `""`
 - channels(akho): `"home-manager, nixpkgs-20.09pre226586.571212eb839"`
 - nixpkgs: `/home/akho/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89129
