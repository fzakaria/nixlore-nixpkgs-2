From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asyncpg: 0.25.0
Date: Fri, 04 Feb 2022 13:41:39 +0000
Message-ID: <158119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158119
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: asyncpg

current version: v0.24.0
desired version: v0.25.0

###### Notify maintainers

maintainers:

@eadwu

###### Note for maintainers
Mautrix-Telegram is broken with current error:
```
Feb 04 14:32:29 matrix-fo mautrix-telegram[715]:     hostlist_ports.append(int(hostspec_port))
Feb 04 14:32:29 matrix-fo mautrix-telegram[715]: ValueError: invalid literal for int() with base 10: '1234:5678:1::2]'
```
it is fixed here: https://github.com/MagicStack/asyncpg/pull/845 and released in v0.25.0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158119
