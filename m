From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Mon, 20 Mar 2023 22:32:04 +0000
Message-ID: <222229.r1349487952@nixpkgs.nixlore.dev>
In-Reply-To: <222229@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#pullrequestreview-1349487952
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks, note that the same thing applies for `cfg.subpixel.rgba` and `10-sub-pixel-$(PREFERRED_SUB_PIXEL_RENDERING).conf`:

- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/10-sub-pixel-bgr.conf
- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/10-sub-pixel-none.conf
- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/10-sub-pixel-rgb.conf
- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/10-sub-pixel-vbgr.conf
- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/7861a719616b4b132b9cac089c6c64f47832edb1/conf.d/10-sub-pixel-vrgb.conf
