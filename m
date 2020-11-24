From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxelands: 1512.00 -> 1704.00
Date: Tue, 24 Nov 2020 14:37:20 +0000
Message-ID: <104705.c733014492@nixpkgs.nixlore.dev>
In-Reply-To: <104705@nixpkgs.nixlore.dev>
References: <104705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104705#issuecomment-733014492
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems more like a issue with Irrlicht engine on aarch64 - see [sourceforge.net/p/irrlicht/bugs/443](https://sourceforge.net/p/irrlicht/bugs/443/) (irrlich thinks the system libpng was compiled with NEON instructions support, but it seems it's not)

Is irrlicht a bundled dependency built within the build of voxeland? Because from the log it seems it's voxeland's build that fails: https://logs.nix.ci/?key=nixos/nixpkgs.104705&attempt_id=ce623944-0fb0-4184-8afb-3211576e4a57
