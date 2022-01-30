From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flexget (via transmission-rpc) is broken in unstable
Date: Sun, 30 Jan 2022 10:24:22 +0000
Message-ID: <157381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157381
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`flexget` (via the `transmission-rpc` python library, which fails to build) does not build in unstable.
The proximate cause, I think, is the recent upgrade of `typing-extensions`.

My understanding is that `transmission-rpc` is built from the latest pip release, which is still 3.3.0 and which declares itself incompatible with `typing-extensions`>=4.0 (not sure if for a good reason).  I don't know a thing about Python packaging in nixpkgs so have no clue what is to be done here.

### Steps To Reproduce
Steps to reproduce the behavior:
1. try building `transmission-rpc` or `flexget` in unstable

### Notify maintainers
@eyjhb (?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157381
