From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mindustry depends on non existing libs
Date: Fri, 08 Apr 2022 19:51:59 +0000
Message-ID: <167915.c1093301161@nixpkgs.nixlore.dev>
In-Reply-To: <167915@nixpkgs.nixlore.dev>
References: <167915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167915#issuecomment-1093301161
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the lib is actually in `pkgs.alsa-plugins` and not in `alsa-lib` so exporting `ALSA_PLUGIN_DIR` in the launcher script should work but I'm still learning nix so I have no idea how to do it.
