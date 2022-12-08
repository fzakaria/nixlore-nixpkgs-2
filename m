From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 08 Dec 2022 21:31:36 +0000
Message-ID: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Creates a new `lib.path` library component, originally proposed in https://github.com/NixOS/nixpkgs/pull/200718. This commit adds two main parts of it:
- The design document covering the main design decisions for this library
- A `lib.path.subpath.isValid` function to check whether a value is a valid subpath according to the design document
- A `lib.path.subpath.normalise` function implementing a safe normalisation of subpaths according to the design document.

In the future further library functions will be implemented upon these two functions, it's the working horse of this path library. The next functions from #200718 that can be implemented are `subpath.join` and `append`, see https://github.com/NixOS/nixpkgs/issues/210426 for progress.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles: 

###### Things done

- [x] Wrote documentation
- [x] Wrote code-covering tests
- [x] Wrote property tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205190
base-commit: a17a819d9b4238b5b9c9ecdc324b8bf3e93eb979
