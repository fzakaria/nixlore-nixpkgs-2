From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makePkgconfigItem: init new function to generate pc files
Date: Wed, 20 Jul 2022 03:03:31 +0000
Message-ID: <178567.r1044321769@nixpkgs.nixlore.dev>
In-Reply-To: <178567@nixpkgs.nixlore.dev>
References: <178567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178567#pullrequestreview-1044321769
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LGTM

Maybe a better writing for the commit message:

```
Useful function to generate pkg-config files for Nix packages that need to create them ad hoc,
like blas and lapack.

Inspiration taken from `makeDesktopItem`.
```
