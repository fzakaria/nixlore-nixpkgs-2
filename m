From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nss: switch the default to 3.44
Date: Wed, 29 Jul 2020 17:16:38 +0000
Message-ID: <94184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94184
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- newest Firefox needs newer version
- cacert keeps being built from newer version
This isn't such a large rebuild, perhaps surprisingly.

This is meant as a quick work-around for various packages having problems (#93955), at least until we know more about what's going on in there.  I'd like fast merge, but I wanted to post this as a PR at least for a while.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94184
base-commit: 500d695aac9ea67195812f309890a911fbc96bda
