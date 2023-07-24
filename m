From: "orowith2os" <orowith2os@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Steam Proton games default back to the old xcursor
Date: Mon, 24 Jul 2023 20:16:22 +0000
Message-ID: <245234.c1648543850@nixpkgs.nixlore.dev>
In-Reply-To: <245234@nixpkgs.nixlore.dev>
References: <245234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245234#issuecomment-1648543850
X-GitHub-Login: orowith2os
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pressure-vessel is essentially a dedicated bubblewrap wrapper (like flatpak) for Steam. It's where the Steam runtime runs.

Do NOT use ~/.icons or ~/.fonts; if you are, use the ~/.local/share paths instead. Just having the legacy paths installed can be VERY messy.

My best guess is that pressure-vessel isn't mounting in the appropriate paths; maybe check their docs: https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/pressure-vessel.md#assumptions
