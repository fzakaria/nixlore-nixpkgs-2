From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darktable 4.2 fails to build with nixpkg version of lensfun 0.3.95
Date: Sat, 24 Dec 2022 19:39:16 +0000
Message-ID: <207610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207610
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm updating the darktable package to the newly release version 4.2, but the build fails because now darktable explicitly doesn't support lensfun 0.3.95, which is the version packaged in nixpkgs.

lensfun 0.3.95 is (1) an alpha version at best, (2) is quite old, and (3) lensfun release 0.3.3 is newer (and compatible with darktable)

I don't mind packaging up lensfun 0.3.3, as I already carry an overlay for it on my system, but I'd like to work out whatever governance issues may arise before I put in that time.

TIA & happy holidays

@flokli  @goibhniu @flosse @mrVanDalo  @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207610
