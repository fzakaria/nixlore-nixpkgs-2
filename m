From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nwg-launchers: no icons shown
Date: Tue, 25 Jan 2022 13:34:06 +0000
Message-ID: <152761.c1021188028@nixpkgs.nixlore.dev>
In-Reply-To: <152761@nixpkgs.nixlore.dev>
References: <152761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152761#issuecomment-1021188028
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works for me with the papirus theme installed with home-manager
snippet from strace
```
newfstatat(AT_FDCWD, "/home/artturin/.nix-profile/share/applications/firefox.desktop", {st_mode=S_IFREG|0555, st_size=302, ...}, 0) = 0
openat(AT_FDCWD, "/home/artturin/.nix-profile/share/applications/firefox.desktop", O_RDONLY) = 12
read(12, "[Desktop Entry]\nCategories=Netwo"..., 8191) = 302
read(12, "", 8191)                      = 0
openat(AT_FDCWD, "/home/artturin/.nix-profile/share/icons/Papirus/96x96/apps/firefox.svg", O_RDONLY) = 13
```
