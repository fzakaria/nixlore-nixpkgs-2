From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustdesk: can not display any CJK characters on GNOME wayland
Date: Wed, 11 Oct 2023 12:52:15 +0000
Message-ID: <259890.c1757623023@nixpkgs.nixlore.dev>
In-Reply-To: <259890@nixpkgs.nixlore.dev>
References: <259890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259890#issuecomment-1757623023
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `noto-fonts-cjk` also breaks Japanese fonts on my browser and other apps so T don't think `noto-fonts` includes them. I checked and `pkgs.noto-fonts-cjk` contains `NotoSansCJK-VF.otf.ttc`  `NotoSansMonoCJK-VF.otf.ttc` which are not included in `pkgs.noto-fonts`. I am not sure why other apps work for you without them.

Be that as it may, I don't think adding `noto-fonts-cjk` as a dependency of rustdesk would make sense.
