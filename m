From: "anas-z0" <anas-z0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwl: 0.3.1 -> 0.4
Date: Mon, 30 Jan 2023 17:40:03 +0000
Message-ID: <212462.c1409045912@nixpkgs.nixlore.dev>
In-Reply-To: <212462@nixpkgs.nixlore.dev>
References: <212462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212462#issuecomment-1409045912
X-GitHub-Login: anas-z0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... After an explanation of why the hell xwayland was removed from inputs.

I couldn't compile it with `xwayland` input  so I changed it to xorg.xcbutilwm and tested Xwayland
like https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/sway/default.nix#L68
