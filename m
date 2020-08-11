From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt514.qtbase build broken on darwin
Date: Tue, 11 Aug 2020 16:47:54 +0000
Message-ID: <95199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95199
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example log: https://hydra.nixos.org/build/125099625
```
ERROR: Cannot compile a minimal program. The toolchain or QMakeSpec is broken.
```

On master this started to fail in the moment of update: #84232 &ndash; but it was merged at once with other staging changes, so I'm not 100% sure that MR was what triggered the failure.  This blocks the `nixpkgs-unstable` channel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95199
