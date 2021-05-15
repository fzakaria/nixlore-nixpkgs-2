From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Minimal/bootstrappable Linux stdenv
Date: Sat, 15 May 2021 11:48:15 +0000
Message-ID: <123095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123095
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation
Currently, NixOS relies on a 130 MB (uncompressed) [bootstrap](https://github.com/NixOS/nixpkgs/blob/50a11f4f4301b9b4cb1f3041fca4f2e71a73d4a5/pkgs/stdenv/linux/bootstrap-files/x86_64.nix) for x86_64-linux. Thus, there is quite a big trusted computing base. With years of effort accumulated in projects such as [live-bootstrap](https://github.com/fosslinux/live-bootstrap), it appears feasible to replace the Linux stdenv with a far smaller base of around 1 KB, while retaining the latest versions of autotools, bash, gcc and so on to bootstrap the rest of Nixpkgs.

See also bootstrap seed reduction carried out in Guix[0].

## References
[0] https://guix.gnu.org/blog/2020/guix-further-reduces-bootstrap-seed-to-25/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123095
