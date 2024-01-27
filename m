From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sat, 27 Jan 2024 11:22:40 +0000
Message-ID: <259629.r1847058462@nixpkgs.nixlore.dev>
In-Reply-To: <259629@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#pullrequestreview-1847058462
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`version` attributes should be `<latest version>-unstable-<YYYY-MM-DD>`, see [/pkgs/README.md#package-naming](https://github.com/NixOS/nixpkgs/blob/0e03f6a2d4d9eacdab1ff8d19b65c7950d580229/pkgs/README.md#package-naming).

And the new `smuview` should ideally be under the new `/pkgs/by-name`. To make that work, in addition to moving the file, you'll need to use `qt5` to get `wrapQtAppsHook`.
