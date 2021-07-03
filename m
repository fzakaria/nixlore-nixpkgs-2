From: "wizardwatch" <wizardwatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtile: 0.0.16 -> 0.0.17
Date: Sat, 03 Jul 2021 22:25:30 +0000
Message-ID: <123257.rc663416046@nixpkgs.nixlore.dev>
In-Reply-To: <123257.patch.46d7bb063b86@nixpkgs.nixlore.dev>
References: <123257@nixpkgs.nixlore.dev> <123257.patch.46d7bb063b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123257#discussion_r663416046
X-GitHub-Login: wizardwatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
> @@ -1,66 +1,127 @@
> [...]
> +, dbus
> +, pytest
> +, xcalc
> +, xclock
> +, xeyes
> +, xorgserver
> +, xterm
> +, xvfb-run

You also need librsvg and lm_sensors. Fontconfig may be needed but I have not yet fixed any of the fontconfig issues.
