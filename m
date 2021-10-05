From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib389 (from 389-ds-base)
Date: Tue, 05 Oct 2021 16:07:45 +0000
Message-ID: <140637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140637
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib389` is both a `python` library and set of applications to help administer/manage a `389-ds-base` server. The `python` applications provided by `lib389` use their own library from the same package.

Our `389-ds-base` derivation does not build/include `lib389` (even though the `nix` code suggests it does).

Some distros (`debian` at least) ship `lib389` separately from `389-ds-base`. We should either create a new `lib389` derivation, or include it in `_389-ds-base`.

I'm not great at `python` packaging for `nixpkgs` so don't know how to create a derivation that is a library and an application which depends on its own library. Anyone want to tackle this or help me?

Maybe @AndersonTorres or @lovesegfault? :man_shrugging: Any and all help appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140637
