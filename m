From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davinci-resolve: package studio version
Date: Sat, 02 Apr 2022 02:59:32 +0000
Message-ID: <166902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166902
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create package "davinci-resolve-studio".

Might need some changes to support license: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1075642604

Check out other derivations like [nvidia](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/os-specific/linux/nvidia-x11/default.nix) to prevent duplication of code. Have one file for general package build and another one for specific versions. (not sure what the best practices are now)

You can add the beta versions too.

Follow up to https://github.com/NixOS/nixpkgs/pull/152113.

@jshcmpbll

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166902
