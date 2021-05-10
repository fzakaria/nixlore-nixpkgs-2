From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: wayland reports window protocol reports "wayland" instead of "wayland/drm"
Date: Mon, 10 May 2021 20:34:25 +0000
Message-ID: <111520.c837296459@nixpkgs.nixlore.dev>
In-Reply-To: <111520@nixpkgs.nixlore.dev>
References: <111520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111520#issuecomment-837296459
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream seems to have resolved this with:
> [We can't get meaningful drm info at about:config as the info gathered too early and GfxPlatformGtk() is not initialized yet.](https://bugzilla.mozilla.org/show_bug.cgi?id=1696937)

The end result means no more seeing `wayland/drm` but everything is working fine as intended.
