From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: textadept: Merge packages?
Date: Wed, 01 Jun 2022 15:56:02 +0000
Message-ID: <175768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175768
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I stumbled across the [textadept](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/textadept) packages the other day, and after investigating a bit I think they should be merged.

**Is there a procedure or set of best practices for merging two packages?**

There are 2 separate packages:
1. `textadept`, which is located in `pkgs/applications/editors/textadept/10`, and is on textadept v10.8.
2. `textadept11`, which is located in `pkgs/applications/editors/textadept/11`, and is at the current release of textadept, v11.3.

I was the one who recently pinned/updated these packages, but previous updates for version 11 have gone into `textadept11` with no backporting to `textadept`, which is why I kept `textadept` on v10.

### History

AFAICT, there is no reason these should be separate packages. They were split in #102488 because someone wanted access to the v11 beta, and the changes have carried forward since.

There seems to be no breaking change or issue between v10 and v11.

### Notify Maintainers

@ioplker, @mirrexagon, @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175768
