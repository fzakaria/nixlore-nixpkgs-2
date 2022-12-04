From: "Prism019" <Prism019@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 and GTK4 applications fail to display Noto CJK fonts.
Date: Sun, 04 Dec 2022 03:12:00 +0000
Message-ID: <204181.c1336309789@nixpkgs.nixlore.dev>
In-Reply-To: <204181@nixpkgs.nixlore.dev>
References: <204181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204181#issuecomment-1336309789
X-GitHub-Login: Prism019
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(to get around having to use `--impure` I entered a shell first)
```
❯ nix shell github:NixOS/nixpkgs/nixos-22.11#gnome.gnome-font-viewer
❯ LC_ALL=en_US.UTF-8 gnome-font-viewer
```
Exhibits the same behaviour.
