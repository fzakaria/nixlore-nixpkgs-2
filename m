From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-studio: Desktop file for unwrapped version
Date: Fri, 18 Nov 2022 07:39:36 +0000
Message-ID: <201737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201737
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using a Nix-compatible Android SDK (such as [this one](https://github.com/tadfisher/android-nixpkgs)), a FHS environment is not needed.

An unwrapped derivation is provided in the `passthru` attribute set of the Android Studio packages, but the desktop file used in the wrapped derivation is not exposed.

It'd be great if there was a way to use the desktop file with the unwrapped derivation.

(@alapshin)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201737
