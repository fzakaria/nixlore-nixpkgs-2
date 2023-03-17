From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fscrypt is no longer experimental
Date: Fri, 17 Mar 2023 23:00:29 +0000
Message-ID: <221731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221731
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs fscrypt package is called `fscrypt-experimental`:

https://github.com/NixOS/nixpkgs/blob/2037f1bbe8cfea60fddd5e369c2bdceaf3abe4e2/pkgs/top-level/all-packages.nix#L12027-L12028

Since [this commit](https://github.com/google/fscrypt/commit/3f865a76c5891b1664136decb4f2eb6ee5391f57) upstream says:

>  README: remove note about stability
> A lot of people are already using fscrypt, so in practice we haven't been breaking backwards compatibility and aren't going to

So I think it's time to call it `fscrypt` in NixOS too, like most other distros do

---

CC maintainer @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221731
