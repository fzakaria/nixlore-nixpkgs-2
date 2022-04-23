From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muon: init at unstable-2022-09-24
Date: Sat, 23 Apr 2022 15:16:59 +0000
Message-ID: <169961.c1107519372@nixpkgs.nixlore.dev>
In-Reply-To: <169961@nixpkgs.nixlore.dev>
References: <169961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169961#issuecomment-1107519372
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current problems are:

- [x] libpkgconf is not being found (solved).
- [x] `-Ddocs=enabled` fails (solved)
- [ ] tests fail (because they try to find Python3 via `#!/usr/bin/env python3` and fail).
- [ ] darwin hates everything

Related:

https://github.com/NixOS/nix/pull/3160
