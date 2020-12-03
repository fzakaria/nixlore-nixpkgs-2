From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox extensions discussion
Date: Thu, 03 Dec 2020 11:02:55 +0000
Message-ID: <105783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105783
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #91724 is merged, it would be nice to have a set of Firefox extensions, that one could easily pick from.

Some aspects have been discussed in the PR already, but making a separate issue seems better.
The main reason for packaging is (https://github.com/NixOS/nixpkgs/pull/91724#issuecomment-737768399)

> They're some of the most security critical and most used programs, I think packaging them would be a good idea. 

We could make it a part of nixpkgs, e.g. `nixpkgs.firefoxExtensions....`, but there some things to keep in mind.

1. Automatically updating them some way ( e.g. like rycee does here https://gitlab.com/rycee/nur-expressions/-/tree/master/pkgs/firefox-addons )
2. Backporting to stable
3. Channels that hang (mostly unstable - security risk, but this is a general thing...)
4. Will create a lot of PRs? One each day or something maybe.

A solution could be, to have it as a separate repository.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105783
