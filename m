From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Channels advancing ahead of cache availability
Date: Thu, 25 Nov 2021 01:58:56 +0000
Message-ID: <147320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147320
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I don't know if "channel update" and "git tag pushed" are separate events, but I have ANOTHER CI job from today where I updated to latest `nixos-unstable` and then had to wait an hour while the world built.

A job that ran a bit later ran in 10 minutes and then failed to push the ref because the older, longer job finished.

see also: https://github.com/NixOS/nixpkgs/issues/146719

First things first:
* is the "channel update" done synchronously with the git tag push?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147320
