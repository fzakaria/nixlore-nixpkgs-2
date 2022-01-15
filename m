From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libredirect support for `mkstemp` family of functions
Date: Sat, 15 Jan 2022 22:34:24 +0000
Message-ID: <155154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155154
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be helpful if `libredirect` also redirected the following functions:

`mkstemp` `mkostemp` `mkstemps` `mkostemps` `mkdtemp` `mktemp`

Shouldn't be particularly tricky, the `XXXXXX` template-suffix business can probably be ignored.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155154
