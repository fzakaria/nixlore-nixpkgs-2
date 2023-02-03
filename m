From: "saviosg" <saviosg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium is unable to load gtk4
Date: Fri, 03 Feb 2023 17:01:00 +0000
Message-ID: <214392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214392
X-GitHub-Login: saviosg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install chromium
2. Launch Chromium with flag "--gtk-version=4"
3. Chromium is unable to load the library and falls back to GTK 3

### Additional context
GTK 4 is needed to be able to use fcitx5 on Chromium.
When the GTK 4 library path is added to LD_LIBRARY_PATH, I am able to use fcitx5 on Chromium.

### Notify maintainers
@primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214392
