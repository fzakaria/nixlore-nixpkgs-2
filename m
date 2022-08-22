From: "vielmetti" <vielmetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tea: dependencies include unlicensed code
Date: Mon, 22 Aug 2022 14:38:17 +0000
Message-ID: <187890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187890
X-GitHub-Login: vielmetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The "tea" package, a CLI for "gitea", included code in a dependency
which does not have a proper license. Subsequent versions of that
dependency update the license (MIT).

Once all the dust settles, "tea" should be updated.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Review https://artemis.sh/2022/08/21/this-program-is-illegally-packaged-in-14-distributions.html
2. Review https://github.com/seletskiy/godiff/issues/4
3. Review https://gitea.com/gitea/tea/pulls/4934.
4. Review https://gitlab.alpinelinux.org/alpine/aports/-/issues/141295.

Observe that the deficiency was mostly an oversight and that the
license was promptly updated once it was brought to the author's attention.

### Expected behavior

All code in nixpkgs has a proper license which reflects the intent of the authors.

### Additional context

This was presented with a lot of drama, but looks relatively easy to fix.

### Notify maintainers

attn @j4m3s-s

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187890
