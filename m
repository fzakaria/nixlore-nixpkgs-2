From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Thu, 23 Mar 2023 11:30:12 +0000
Message-ID: <221229.c1481024918@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1481024918
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it with `nix shell 'github:NixOS/nixpkgs/refs/pull/221229/head#anki'` running sway on NixOS 22.11. I have `ANKI_WAYLAND` set to `1` and `QT_QPA_PLATFORM` set to `wayland-egl`.

`anki-bin` works most of the time, though after changing display configurations, it sometimes fails (though with a different error message, after briefly showing the main window).

I also tested `anki-bin` (and other Qt apps) from the branch of this change, which started without error on wayland
