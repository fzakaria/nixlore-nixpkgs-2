From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add avif support to KDE
Date: Sun, 06 Jun 2021 09:05:08 +0000
Message-ID: <125920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125920
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [kimageformats](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/kde-frameworks/kimageformats.nix) library has support for AVIF since the [release of KDE frameworks 5.78.0](https://kde.org/announcements/frameworks/5/5.78.0/). [Link to the commit](https://invent.kde.org/frameworks/kimageformats/-/commit/34a9ec1b06844a4caca1362ee15fc8a4143931e6) that added AVIF support. The support is optional however, and requires the libavif library to be present. I imagine one needs to package [libavif](https://github.com/AOMediaCodec/libavif) for nixos, then add it to the `buildInputs`/`CXXFLAGS` similarly to how it's done for openexr already.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125920
