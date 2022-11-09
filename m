From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Wed, 09 Nov 2022 09:35:43 +0000
Message-ID: <184833.c1308471833@nixpkgs.nixlore.dev>
In-Reply-To: <184833@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#issuecomment-1308471833
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr, as an alternative, though not integrated with either the classic or the systemd NixOS stage-1, the Mobile NixOS stage-1 is a drop-in replacement now. It supports unlocking LUKS volumes.

And from experience with different devices, yes you're likely missing the module(s) required for the touchscreen if LVGL can't use it. That's at least what happens with my libinput driver for LVGL.

And LVGL can be made to work with either fbdev or DRM, so yes, unl0kr is likely a better option.
