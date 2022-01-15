From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 5.27.1 -> 5.29.1
Date: Sat, 15 Jan 2022 17:19:08 +0000
Message-ID: <154003.c1013719429@nixpkgs.nixlore.dev>
In-Reply-To: <154003@nixpkgs.nixlore.dev>
References: <154003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154003#issuecomment-1013719429
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Electron bump (https://github.com/signalapp/Signal-Desktop/commit/bbc13d058e32ffb681315ee1434fc3d0c0424a93; 15 -> 16; i.e. Chromium 94 -> 96) was already part of 5.27.0 so I guess subsequent updates shouldn't really make things worse. Then again 5.28.0 doesn't launch on my Wayland-only setup at all so maybe Electron patch releases (https://github.com/signalapp/Signal-Desktop/commit/46ddcc50f9efbd492126dad9f215a2a66e39995b) can also make things worse?

Edit: That Electron patch release indeed makes things worse... I cannot launch Signal-Desktop version 5.28.0 on a Wayland-only setup (I also tried it with `--use-gl=swiftshader` and a few other flags).
