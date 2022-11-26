From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] moonraker: unstable-2022-04-23 -> unstable-2022-11-18, nixos/moonraker: fixes
Date: Sat, 26 Nov 2022 01:06:35 +0000
Message-ID: <201963.c1327946541@nixpkgs.nixlore.dev>
In-Reply-To: <201963@nixpkgs.nixlore.dev>
References: <201963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201963#issuecomment-1327946541
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You will need to version gate this change, but I do support the idea.

If you are talking about the Moonraker version in case the user overlays it, the new `-d` argument doesn't exist on older versions of Moonraker, so they already don't work with the new module. Adding code to support older unstable versions needlessly complicate things.

If you mean stateVersion, there is no good way to keep supporting the option once upstream entirely removes the setting, short of doing symlinks which also complicate things.
