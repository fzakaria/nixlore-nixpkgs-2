From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unity3d: Remove
Date: Thu, 16 Jun 2022 19:33:20 +0000
Message-ID: <177918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177918
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is non-free, starts but requires an account to work with and
crashes upon exit:

```
$ unity-editor
Segmentation fault (core dumped)
```
The last nixpkgs update in 2019 bumped it to a version from 2018, while
upstream continues to update regularly.

`meta.maintainer` is not empty but this package is effectively
unmaintained.

Unless someone invests into this package, it ought to be removed as it
depends on deprecated GTK2.

See #39976.

@tesq0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177918
base-commit: 3ae0e9c86e057fe50852c2b311e6a489d81c14c9
