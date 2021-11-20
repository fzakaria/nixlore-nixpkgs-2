From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 01:18:36 +0000
Message-ID: <146714.c974566766@nixpkgs.nixlore.dev>
In-Reply-To: <146714@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#issuecomment-974566766
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, this is orthogonal with this PR. Even with the programs.retroarch we will need to support non-NixOS systems, e.g.: macOS. In this case the only option they have is to use either override or withPackages, even if it is sub-optiomal

BTW, I want to eventually solve this problem, however I am trying to ask upstream for help so we don't need to patch too much. See issue https://github.com/libretro/RetroArch/issues/13251 for details.

Even if a better solution for the core issue came afterwards, I still think that having a module is worth it. With it, we can allow folks to fully customize RetroArch (for example, this would make NixOS a good replacement for RetroPie).

Does this make sense @aanderse ? If you want, feel free to ask me more details on Matrix.
