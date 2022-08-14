From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyqt5 build on darwin-aarch64
Date: Sun, 14 Aug 2022 08:43:03 +0000
Message-ID: <186489.c1214312658@nixpkgs.nixlore.dev>
In-Reply-To: <186489@nixpkgs.nixlore.dev>
References: <186489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186489#issuecomment-1214312658
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I know how to fix it easily, but a bit ugly - add `minimum-macos-version = "11.0"` for aarch64-darwin in `pyproject.toml` somewhere here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyqt/5.x.nix#L32-L46. Will prepare PR with changes.
