From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xdg-open does not work in steam-run
Date: Tue, 13 Jun 2023 17:42:53 +0000
Message-ID: <237581.c1589761119@nixpkgs.nixlore.dev>
In-Reply-To: <237581@nixpkgs.nixlore.dev>
References: <237581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237581#issuecomment-1589761119
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately works on my machine under steam-run, on nixos-unstable with xdgOpenUsePortal enabled which isn't useful for debugging.

I'm not seeing the `(objectpath '/org/freedesktop/portal/desktop/request/1_1853/t',)` output that typically shows up when that is in use.

Is `$NIXOS_XDG_OPEN_USE_PORTAL` set in that shell as expected? Is your steam-run also from a recent nixpkgs?
