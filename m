From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add avif support to KDE
Date: Sun, 06 Jun 2021 09:21:57 +0000
Message-ID: <125920.c855367448@nixpkgs.nixlore.dev>
In-Reply-To: <125920@nixpkgs.nixlore.dev>
References: <125920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125920#issuecomment-855367448
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libavif is already packaged in `pkgs/development/libraries/libavif`. So maybe just adding `libavif` to `buildInputs` in `pkgs/development/libraries/kde-frameworks/kimageformats.nix` is enough?

@est31 Can you try if that works for you and if it did send a pull request?
