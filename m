From: "Net-Mist" <Net-Mist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hebrew spell checker by default
Date: Fri, 31 Dec 2021 18:01:44 +0000
Message-ID: <152981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152981
X-GitHub-Login: Net-Mist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

### Describe the bug
In some gtk applications (Zim for instance). I discover that I had by default an Hebrew spell checker.
This looks like a weird configuration and after investigation, I discover that pygtkspellcheck uses pyenchant that uses enchant that is built with hspell (a Hebrew spellchecker, not to confound with hunspell a generic one) as propagatedBuildInputs (see line 39 of .https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/enchant/2.x.nix)

I was wondering if this was on purpose, or if this is an issue that need to be fixed. And if so, how could I help ?

### Steps To Reproduce
Steps to reproduce the behavior:
1. install any app that uses pygtkspellcheck
2. see that by default, the spellchecker has a Hebrew option

### Expected behavior
If we don't need a Hebrew spellchecker, then don't install it

### Notify maintainers
@jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152981
