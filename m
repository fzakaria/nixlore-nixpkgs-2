From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dirs is currently broken (Freedesktop, NixOS desktop)
Date: Fri, 24 Mar 2023 14:01:09 +0000
Message-ID: <221604.c1482852015@nixpkgs.nixlore.dev>
In-Reply-To: <221604@nixpkgs.nixlore.dev>
References: <221604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221604#issuecomment-1482852015
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They can always customize the values in `~/.config/user-dirs.dirs`. Successive runs of `xdg-user-dirs-update` will not overwrite user’s preference. For example, I am setting `XDG_DESKTOP_DIR="$HOME/"`, which removes the `Desktop` directory.

If someone wants to manage it declaratively, they will need to hit home-manager: https://nix-community.github.io/home-manager/options.html#opt-xdg.userDirs.enable
