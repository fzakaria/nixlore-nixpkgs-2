From: "jpas" <jpas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sage: Test failure
Date: Mon, 06 Jul 2020 22:40:42 +0000
Message-ID: <92518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92518
X-GitHub-Login: jpas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The tests related to sagenb fail. https://hydra.nixos.org/build/123157309/nixlog/1
This failure seems to be cause by the deprecation of SecureCookie in werkzeug as of 1.0 (in pr #89723).

Sagenb is deprecated https://wiki.sagemath.org/sagenb, so we could disable these tests to fix the build.

It may also be worthwhile to put some effort into packaging Sage 9.1 and 9.2. But these use python3 as a base so the update may be non-trivial.

**Notify maintainers**
@timokau 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92518
