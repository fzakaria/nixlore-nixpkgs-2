From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsixel fork could act as the new upstream
Date: Wed, 09 Jun 2021 17:45:27 +0000
Message-ID: <126388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126388
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`libsixel` has been marked as insecure because it has two known CVEs and upstream has gone inactive (#111579). The project is forked by a new maintainer:

https://github.com/saitoha/libsixel/issues/154

If anyone is interested in this library, please consider switching the derivation to this new upstream (after vetting), and taking over maintainership of the derivation (since the original maintainer of the derivation is inactive).

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: libsixel
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126388
