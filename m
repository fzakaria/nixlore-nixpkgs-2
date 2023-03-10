From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] v4l-utils: move wrapQtAppsHook to buildInputs
Date: Fri, 10 Mar 2023 03:56:38 +0000
Message-ID: <220431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220431
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


wrapQtAppsHook is currently in nativeBuildInputs, which causes it to
attempt to use the buildPlatform's QT libraries.  Let's fix cross by
moving it to buildInputs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220431
base-commit: 92a9b81a531940fb92143e774315365669e66754
