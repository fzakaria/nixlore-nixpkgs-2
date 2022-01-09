From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sun, 09 Jan 2022 03:03:32 +0000
Message-ID: <153038.rc780728808@nixpkgs.nixlore.dev>
In-Reply-To: <153038.rc780727293@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev> <153038.rc780727293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#discussion_r780728808
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -289,6 +289,45 @@
> [...]
> +, "thelounge-theme-purplenight"
> +, "thelounge-theme-scoutlink"
> +, "thelounge-theme-seraphimrp"
> +, "thelounge-theme-solarized"
> +, "thelounge-theme-solarized-fork-monospace"
> +, "thelounge-theme-zenburn"
> +, "thelounge-theme-zenburn-monospace"
> +, "thelounge-theme-zenburn-sourcecodepro"

If you have an idea how to accomplish that dynamically that would be neat. I'd be fine with referencing those manually.
