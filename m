From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 1.3.1
Date: Sun, 09 Apr 2023 14:14:02 +0000
Message-ID: <225175.c1501138904@nixpkgs.nixlore.dev>
In-Reply-To: <225175@nixpkgs.nixlore.dev>
References: <225175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225175#issuecomment-1501138904
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue, bitwarden and jitsi-meet-electron put `--add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"` in their makeWrapper command but I tried those programs on sway and xeyes tells me they are still running on Xorg. How to run on wayland?
