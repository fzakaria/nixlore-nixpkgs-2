From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6Packages.qtools - binaries are in .dev output
Date: Thu, 24 Nov 2022 02:24:54 +0000
Message-ID: <202622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202622
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
qt6Packages.qttools contains a number of tools, that are also useful outside of package building. I am specifically thinking about qdbus and qdbusviewer.

In qt5, they are part of qttools.bin but with qt6, they are in qttools.dev which means bringing them into your environment causes a long list of other .dev dependencies to be brought in.

Cc: @nickcao

Reference: #202293

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202622
