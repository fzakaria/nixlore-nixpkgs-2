From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] maintainers/teams: add gcc
Date: Thu, 29 Apr 2021 08:07:40 +0000
Message-ID: <121135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121135
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For many GCC packages, I am listed as the sole maintainer. This is only because I've updated GCC in the past and added myself as a maintainer. I propose we change this to people who do actually regularly work on GCC (I'd be fine being in this team, but definitely not as the sole maintainer)

People who frequently work on GCC according to `git log --since "2 years" --format="for
mat:%aN" ./pkgs/development/compilers/gcc | sort | uniq -c | sort -n`:

- [x] @Ericson2314 
- [x] @vcunat 
- [ ] @matthewbauer 
- [x] @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121135
base-commit: 4f51b501fe6c6bd19fdefae272a42f16820f3cdd
