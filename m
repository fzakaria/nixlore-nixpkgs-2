From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs: support corepack
Date: Wed, 22 Jun 2022 21:23:13 +0000
Message-ID: <178640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178640
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NodeJS ships with corepack nowadays, and with `corepack enable` that installs a bunch of wrappers for npm, pnpm, yarn so that they honor the `packageManager` field in package.json.

It's fairly trivial to ship these wrappers too. I wouldn't mind if they were part of the regular nodejs package, but perhaps they should be a separate corepack package?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178640
