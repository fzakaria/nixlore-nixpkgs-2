From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.lists.groupBy docs are inaccurate
Date: Thu, 17 Jun 2021 14:56:40 +0000
Message-ID: <127227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127227
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
This line
https://github.com/NixOS/nixpkgs/blob/5c770035c8fa1e84b1362dc2fe6da30be0eef363/lib/lists.nix#L321
claims that `groupBy` returns a "list of lists", but it actually returns an attribute set whose values are lists.

**To Reproduce**
N/A, this is merely a doc bug.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- lib.lists
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127227
