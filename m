From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "qt5, libsForQt5: 5.12 -> 5.14 on darwin"
Date: Sun, 14 Aug 2022 18:21:36 +0000
Message-ID: <185616.c1214426507@nixpkgs.nixlore.dev>
In-Reply-To: <185616@nixpkgs.nixlore.dev>
References: <185616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185616#issuecomment-1214426507
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl yes `qt5` was broken on aarch64-darwin all this time, moreover it was explicitly disabled here https://github.com/NixOS/nixpkgs/blame/7908242f926b3df62b46e98a69e88a2a60265125/pkgs/development/libraries/qt-5/modules/qtbase.nix#L377 until I've fixed build for Qt 5.15 here: https://github.com/NixOS/nixpkgs/commit/940b020fe73f1882163060e90300bc46732f19f9
