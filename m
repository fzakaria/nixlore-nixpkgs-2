From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: Respect NIXOS_OZONE_WL
Date: Thu, 28 Mar 2024 13:07:38 +0000
Message-ID: <250178.c2025143635@nixpkgs.nixlore.dev>
In-Reply-To: <250178@nixpkgs.nixlore.dev>
References: <250178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250178#issuecomment-2025143635
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change is still relevant - it launches GitKraken using Wayland (instead of XWayland) when the `NIXOS_OZONE_WL` environment variable is set, which is expected of most compatible Electron apps in Nixpkgs.

Ok, thanks for the clarification. I tested running GitKraken with `NIXOS_OZONE_WL` env var set and checked with `xwininfo` that the app is indeed not using xwayland. LGTM.

For the purpose of satisfying my curiosity, did you see any performance improvements while running GitKraken with wayland instead of xwayland?
