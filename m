From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrgb-plugin-hardwaresync,openrgb-plugin-effects: init at 0.8
Date: Mon, 19 Dec 2022 13:56:20 +0000
Message-ID: <206404.c1357708757@nixpkgs.nixlore.dev>
In-Reply-To: <206404@nixpkgs.nixlore.dev>
References: <206404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206404#issuecomment-1357708757
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the latest version, [you can add a plugin path during build time](https://gitlab.com/CalcProgrammer1/OpenRGB/-/merge_requests/1534) with `OPENRGB_EXTRA_PLUGIN_DIRECTORY`.
It's only a single path, but I guess it can be solved with `symlinkJoin`.
