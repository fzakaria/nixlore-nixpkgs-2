From: "sidkshatriya" <sidkshatriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `erlang` always wants to update to odbc version
Date: Sat, 25 Sep 2021 20:07:46 +0000
Message-ID: <139473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139473
X-GitHub-Login: sidkshatriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have installed `erlang` via nix package manager on my Ubuntu 20.04 system (`nix (Nix) 2.4pre20210908_3c56f62`). The installation works fine.

Currently it is `erlang-24.0.6`

Today when I typed in `nix-env -u '*' --dry-run` I saw the following:
```
(dry run; not doing anything)
upgrading 'erlang-24.0.6' to 'erlang-24.0.6-odbc'
...
```

### Expected behavior
There is no reason why I should be updated to the odbc version if I have installed just `erlang`. This has happened before too. On an older version of `erlang`, the same problem happened -- nix wanted to upgrade me to erlang odbc version. 

(Also note that odbc is part of the version i.e. it is `erlang-24.0.6-odbc` and not something like `erlang_odbc-24.0.6` -- this may or may not be relevant)

cc: @ankhers @Br1ght0ne @DianaOlympos @gleber @happysalada @yurrriq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139473
