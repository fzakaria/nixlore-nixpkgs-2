From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a basic network connectivity test for systemd-resolved to prevent bugs like #107537 from being merged into the unstable channel
Date: Sat, 26 Dec 2020 04:01:43 +0000
Message-ID: <107608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107608
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm not very familiar with nixos tests but apparently, none of the existing tests are able to detect #107537. Considering that bugs like this can have a huge impact on the user we might want to add a test.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107608
