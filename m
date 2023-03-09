From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: use python3 (to fix cross)
Date: Thu, 09 Mar 2023 20:44:07 +0000
Message-ID: <220318.c1462773429@nixpkgs.nixlore.dev>
In-Reply-To: <220318@nixpkgs.nixlore.dev>
References: <220318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220318#issuecomment-1462773429
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/07fba224fa438fa7035d237eb8eabb8723572b9f/pkgs/development/libraries/qt-5/5.15/default.nix#L176 its not python2, the problem is that python3 isn't from __splicedPackages. fix in https://github.com/NixOS/nixpkgs/pull/220374
