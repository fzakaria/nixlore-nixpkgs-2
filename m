From: "elliot-u410" <elliot-u410@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: Built-in tool to bundle executable with dynamic libraries
Date: Thu, 24 Mar 2022 19:53:34 +0000
Message-ID: <165682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165682
X-GitHub-Login: elliot-u410
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently had to bundle a C++ app for distribution to macOS users who do not have Nix and do not want to build the project themselves.

I came up with a quick script (found here: https://gist.github.com/elliot-midnight/90a8fb90a577bce30fc7c6fae2f31abb) that got the job done. This was simple enough that it made me curious why this isn't already built-in to nixpkgs. Or maybe it is and I couldn't find it.

If this doesn't exist, should I try to polish this up to work on Linux too and submit it? What limitations am I missing?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165682
