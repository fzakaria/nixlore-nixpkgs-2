From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium not getting a correct QT backend support
Date: Fri, 28 Apr 2023 16:06:26 +0000
Message-ID: <228751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228751
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Chromium has a build flag `use_qt=true`, and is by default since 108. However, it seems neither the dependencies have changed accordingly nor an option to opt in them appears.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch chromium with `--enable-features=AllowQt`.
2. Open Settings => Appearance.
3. Click on the "Use QT" button and see nothing happens.

### Expected behavior
1. Chromium package should provide an option to opt in/out QT dependencies.
2. When the QT dependencies is used, the "Use QT" toggle should work.

### Additional context
The chromium issue to track QT backend support: https://bugs.chromium.org/p/chromium/issues/detail?id=1317782

Related discussion in Arch Linux bugs tracker: https://bugs.archlinux.org/task/76769

### Notify maintainers

@primeos @thefloweringash

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228751
