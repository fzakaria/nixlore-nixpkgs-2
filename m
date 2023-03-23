From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Thu, 23 Mar 2023 12:39:36 +0000
Message-ID: <221229.c1481125578@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1481125578
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s possible that Plasma forces it to use Xwayland. Did you set `QT_QPA_PLATFORM` to a specific value? You can force it to `wayland` or `wayland-egl`. Alternatively, you can use `xeyes` from `xorg.xeyes` to check if the eyes move if you move your cursor on anki (if they do, it is running under X), though that might not work with Plasma.
