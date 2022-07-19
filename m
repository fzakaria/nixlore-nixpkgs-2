From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix build for aarch64-darwin
Date: Tue, 19 Jul 2022 21:57:33 +0000
Message-ID: <180327.c1189590586@nixpkgs.nixlore.dev>
In-Reply-To: <180327@nixpkgs.nixlore.dev>
References: <180327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180327#issuecomment-1189590586
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found in GitHub [original commit](https://github.com/Mushroom/qtbase/commit/abc52460201bc5c7603505bb187138b0c59291) [used in homebrew](https://raw.githubusercontent.com/Homebrew/formula-patches/9dc732/qt/qt-split-arch.patch) and after applying it and removing `-platform macx-clang` configure option qtbase v5.15 builds on aarch64-darwin.
