From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Sun, 24 Jul 2022 00:36:32 +0000
Message-ID: <176819.c1193217457@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1193217457
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to add an option `programs.fastfetch.settings`? In the latest revisions added support for global configuration.

What will it contain? I think I can add it later on, after this gets merged.

> When installing a package on system, folder `/run/current-system/sw/share/fastfetch` is not created. The `share/fastfetch/presets` folder contains necessary presets for fastfetch.

If you are installing it user-wise and not on entire system, the folder is present in `~/.nix-profile/share/fastfetch/presets`. I'm not sure about how it works when it's installed system-wide, though.
