From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: itk: create updateScript
Date: Fri, 24 Mar 2023 18:27:10 +0000
Message-ID: <222929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222929
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`itk` depends on several `remote` modules specified in its CMake files but in the `itk` Nix expression we currently hardcode these (since CMake tries to download them at compile time otherwise and crashes if disallowed from doing so).  It would be nice to have an update script to handle updating these automatically.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222929
