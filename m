From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clapper should depend on gstreamer-vaapi for hardware acceleration
Date: Mon, 14 Feb 2022 08:03:17 +0000
Message-ID: <159952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159952
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clapper will make use of gstreamer's hardware acceleration if available, but our packaging https://github.com/NixOS/nixpkgs/blob/89cdde9e9ef36f82b745f5bc068bcb9bb0778ba3/pkgs/applications/video/clapper/default.nix currently doesn't depend on those packages: e.g. gstreamer-vaapi.

I've tried this before (unsuccessfully), and I intend to try again, but if someone gets there first that'd be great. :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159952
