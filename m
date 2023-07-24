From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: prefer wrapper over patch
Date: Mon, 24 Jul 2023 15:32:43 +0000
Message-ID: <244861.r1543752348@nixpkgs.nixlore.dev>
In-Reply-To: <244861@nixpkgs.nixlore.dev>
References: <244861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244861#pullrequestreview-1543752348
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and works fine.

Even after manually editing `~/.config/retroarch/retroarch.cfg` with garbage for the `libretro_directory`, `libretro_info_path` and `assets_directory` options, RetroArch still returned it to the defaults.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
