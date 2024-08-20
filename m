From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: 2020-03-09 -> 2024-05-13
Date: Tue, 20 Aug 2024 08:23:21 +0000
Message-ID: <221306.c2298267020@nixpkgs.nixlore.dev>
In-Reply-To: <221306@nixpkgs.nixlore.dev>
References: <221306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221306#issuecomment-2298267020
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to gn used in [chromium 126](https://github.com/NixOS/nixpkgs/blob/748cc6d3b2251d39bcedb822de3c5f4796186cd9/pkgs/applications/networking/browsers/chromium/upstream-info.nix#L11-L16). I decided not to bump to gn 2024-06-06 (revnum 2174) from [chromium 127](https://github.com/NixOS/nixpkgs/blob/062f810112efede2b678b846910d22b458dab756/pkgs/applications/networking/browsers/chromium/upstream-info.nix#L11-L16) because it requires [relaxing hardening flags](https://github.com/NixOS/nixpkgs/blob/062f810112efede2b678b846910d22b458dab756/pkgs/applications/networking/browsers/chromium/default.nix#L58-L60).

I have again successfully built the following direct reverse dependencies on x86_64-linux:

- skia-aseprite
- neovide
- libsForQt5.qt5.qtwebengine
- qt6.qtwebengine
- chromium
- v8
- python31XPackages.skia-pathops
