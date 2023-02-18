From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-shutdown: use prebuilt shutdown ramfs derivation
Date: Sat, 18 Feb 2023 01:51:32 +0000
Message-ID: <216866.c1435447359@nixpkgs.nixlore.dev>
In-Reply-To: <216866@nixpkgs.nixlore.dev>
References: <216866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216866#issuecomment-1435447359
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I just checked and the closure size difference for `nixosTests.systemd-shutdown.config.nodes.machine.system.build.toplevel` for before and after 03dcc0d79 is 598.25 MiB -> 619.32 MiB

So ~21.07 MiB increase

Is that acceptable @ElvishJerricco?
