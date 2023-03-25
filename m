From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] [WIP] File set combinators
Date: Sat, 25 Mar 2023 01:13:43 +0000
Message-ID: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR rethinks @roberth's original [source combinators](https://github.com/NixOS/nixpkgs/pull/112083) into a more composable datatype: Sets of files. Nothing is decided yet, but I'm really amazed by how well this is working.

The abstraction here allows efficient and lazy operations on a set of files. Typical set operations are supported, including union, intersection, difference and filtering.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles: 

Update: This has now been mostly incrementally merged! See https://github.com/NixOS/nixpkgs/issues/266356 for more info.

### Plan
1. [x] Get the code fully working, but without fully commented code
2. [x] Write clean introduction and reference documentation
   1. [x] Reference
   2. [x] Introduction
4. [x] Make a Discourse post, showing off the concept and how people can try it out, to get wider feedback: https://discourse.nixos.org/t/easy-source-filtering-with-file-sets/29117
6. [ ] ~~Iterate the above until everybody is happy with the design~~
    Despite reaching out to the community, not much feedback was given. This does mean that there's no complaints about it either though. Because of this, I'll move towards implementing it, see https://github.com/NixOS/nixpkgs/pull/222981#issuecomment-1641110172
8. [x] Split up this PR into smaller more incremental PR's, see https://github.com/NixOS/nixpkgs/issues/266356

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222981
base-commit: ddb6fe5ba3df04acaebc8013f4714f0a369d4050
