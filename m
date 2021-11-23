From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcolor3 not working on wayland
Date: Tue, 23 Nov 2021 14:42:21 +0000
Message-ID: <146670.c976646965@nixpkgs.nixlore.dev>
In-Reply-To: <146670@nixpkgs.nixlore.dev>
References: <146670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146670#issuecomment-976646965
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make sure the environment variable is passed to the service using `strings /proc/$(systemctl show --property MainPID --value --user xdg-desktop-portal.service)/environ | grep XDG_CURRENT_DESKTOP`

Also possibly relevant https://github.com/flatpak/xdg-desktop-portal/issues/656#issuecomment-976456317.
