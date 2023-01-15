From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmake2cmake: init at 1.0.2
Date: Sun, 15 Jan 2023 03:00:45 +0000
Message-ID: <208901.r1249102167@nixpkgs.nixlore.dev>
In-Reply-To: <208901@nixpkgs.nixlore.dev>
References: <208901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208901#pullrequestreview-1249102167
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks like the purpose of this package is to provide a CLI and not a Python API?  In this case it should be called from `all-packages.nix` rather than reside in `python-packages.nix` (and reside in a file in the appropriate place rather than in `pkgs/development/python-modules.nix` unless there's also a Python package, in which case `toPythonApplication` should be used)
