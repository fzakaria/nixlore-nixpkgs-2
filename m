From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: remove: gradle_5
Date: Sat, 10 Dec 2022 12:30:36 +0000
Message-ID: <205455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205455
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last release of Gradle with major version number 5 was on 2019-11-01, and there seems to be just two dependent packages:

 * [`jd-gui`](https://github.com/NixOS/nixpkgs/blob/f8fc2323e9ba9d25aebef0a15cec5ca5cabdc495/pkgs/tools/security/jd-gui/default.nix) (I'd have to check whether this builds with Gradle 7.)
 * [`javaPackages.openjfx15`](https://github.com/NixOS/nixpkgs/blob/f8fc2323e9ba9d25aebef0a15cec5ca5cabdc495/pkgs/development/compilers/openjdk/openjfx/15.nix) (I am fairly certain that could be built with Gradle 7. This version is EOL.)
 
 Let's remove Gradle 5.

/cc @tjni @liff @thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205455
