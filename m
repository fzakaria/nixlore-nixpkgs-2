From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get `adb` and `fastboot` builds from source (via robotnix)
Date: Thu, 22 Oct 2020 22:59:10 +0000
Message-ID: <101425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101425
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

1. One of the few things on my systems that isn't portable over to aarch64 is `adb` and `fastboot`.
2. One of the few remaining non-free packages (or at least requiring explicit opt-in) on my system is `adb`.

It seems like Robotnix already is building `adb`/`fastboot`, but I don't know how much work it would be to extract a 'minimal' piece that could be pulled into nixpkgs.

It would be nice to have these natively, freely built from source.

cc: @danielfullmer (and since I haven't had a chance to say it anywhere else, awesome talk, awesome project, thank you!)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101425
