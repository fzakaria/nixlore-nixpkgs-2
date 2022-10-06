From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Thu, 06 Oct 2022 18:47:17 +0000
Message-ID: <194578.c1270537081@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1270537081
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also we should consider building it with [Qt 6](https://github.com/obsproject/obs-studio/discussions/6481), which may cause plugin incompatibilities however.

Checked the used dependencies, we missing `qtx11extras` for Qt6. As I didn't found libsForQt6 I would have imported qt6 and use `qt6.qtbase` and `qt6.qtsvg`? Or do we have to move the obs-studio package to `qt6-packages.nix`?

@raphaelr Thanks for looking into and helping out 🥇
