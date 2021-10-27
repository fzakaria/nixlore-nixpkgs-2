From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gradle: add 7.3-rc-3, 6.8 -> 6.9.1
Date: Wed, 27 Oct 2021 13:27:17 +0000
Message-ID: <143152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143152
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the most recent release candidate, while keeping `gradle_latest` pointing at the latest (non-candidate) release.

Bumped 6.8 to 6.9.1.

Standing by for Gradle 7.3

```sh
nix-prefetch-url "https://services.gradle.org/distributions/gradle-7.3-bin.zip"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143152
base-commit: b6b71e8b044bd038cc0b314feedc344b1fb8f1ee
