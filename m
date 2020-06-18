From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: global search for most recent version (across the different branches python-updates/haskell-updates/staging etc)
Date: Thu, 18 Jun 2020 12:35:23 +0000
Message-ID: <90915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90915
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
I run on nixos-unstable. Upon a problematic package, I used to check master/staging for any potential solution or the tracker. In last resort I would try to bump it myself or use the last working version.

I've now realized I also "have to" check python-updates/haskell-updates maybe even staging-next.
I hope we can have a search engine to search for the highest version across those (maybe a nix search with nixFlake could show this), document it a bit. Alternatively if anyone has a snippet to accomplish this, I would gladly steal it.

Unrelated but not worth its own ticket on the python-update branch @FRidh, at runtime, gevent complains with
```
    from pkg_resources import iter_entry_points
ModuleNotFoundError: No module named 'pkg_resources'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90915
