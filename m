From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fheroes2: 0.9.20 -> fheroes2-android
Date: Thu, 27 Oct 2022 19:01:02 +0000
Message-ID: <198000.c1293943127@nixpkgs.nixlore.dev>
In-Reply-To: <198000@nixpkgs.nixlore.dev>
References: <198000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198000#issuecomment-1293943127
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, some tags are non-versions. Let's use `gitUpdater` instead: https://github.com/NixOS/nixpkgs/pull/198115

It uses version-only filters: `pkgs/common-updater/generic-updater.nix:    tags=$(echo "$tags" | ${gnugrep}/bin/grep "^[0-9]")`
