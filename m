From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-qt: add qtsvg depedency
Date: Wed, 25 Aug 2021 17:47:31 +0000
Message-ID: <135683.c905745428@nixpkgs.nixlore.dev>
In-Reply-To: <135683@nixpkgs.nixlore.dev>
References: <135683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135683#issuecomment-905745428
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In packages called via `libsForQt5*.callPackage` (like `neovim-qt`), `qtbase` etc automatically refer to the correct `qt5*` package set for the selected Qt5 version, i.e. in `libsForQt512.callPackage` `qtbase` == `qt512.qtbase`.

Please make your commits comply with the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
