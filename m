From: "emilywilder" <emilywilder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS installation has mount point without nobrowse
Date: Wed, 09 Sep 2020 20:20:36 +0000
Message-ID: <97594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97594
X-GitHub-Login: emilywilder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Fresh installation on macOS has the /nix store without the nobrowse flag

**To Reproduce**
Steps to reproduce the behavior:
1. sh <(curl -L https://nixos.org/nix/install) --darwin-use-unencrypted-nix-store-volume
2. enter sudo password
3. run mount command
4. see result of /dev/diskxsy on /nix (apfs, local, journaled)

**Expected behavior**
/dev/diskxsy on /nix (apfs, local, journaled, nobrowse)

**Additional context**
I have the impression it should have the nobrowse flag from https://nixos.org/manual/nix/stable/#sect-macos-installation

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(emily): `"nixpkgs-20.09pre242495.3c0e3697520"`
 - nixpkgs: `/Users/emily/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97594
