From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio-filemanager: init at 0.9.10
Date: Sun, 14 Mar 2021 03:36:20 +0000
Message-ID: <116259.c798826944@nixpkgs.nixlore.dev>
In-Reply-To: <116259@nixpkgs.nixlore.dev>
References: <116259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116259#issuecomment-798826944
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Resulting executable filename is `dev.tchx86.Portfolio`. Is this intended?

yes https://github.com/tchx84/Portfolio/blob/4174bfa1f827d6162b14a7977ef46c9a5f96fbea/src/meson.build#L24

the aur package symlinks it to `portfolio` https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=portfolio-file-manager#n27
i think we should symlink it to `portfolio-filemanager` since `bin/portfolio` already exists in pkgs.portfolio
