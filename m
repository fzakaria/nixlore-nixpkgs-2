From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser-qt5: replace qt5.qutebrowser
Date: Sat, 26 Aug 2023 21:20:09 +0000
Message-ID: <251671.r1597047386@nixpkgs.nixlore.dev>
In-Reply-To: <251671@nixpkgs.nixlore.dev>
References: <251671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251671#pullrequestreview-1597047386
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is already named `qutebrowser`.

We already have a package named `qutebrowser-qt6`.

There is no need to pollute `top-level/all-packages.nix` with yet-more decorated package names.  Prior to #250171 we were automatically detecting and using the newest available version of QT for the `qutebrowser` package.  That's the right way to do it.
