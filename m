From: "devins2518" <devins2518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.diskdev_cmds: fix build on m1 by bumping xnu version
Date: Sun, 16 Jan 2022 20:29:43 +0000
Message-ID: <155077.c1013946808@nixpkgs.nixlore.dev>
In-Reply-To: <155077@nixpkgs.nixlore.dev>
References: <155077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155077#issuecomment-1013946808
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That file seems to be auto-generated from the `generate-sdl-packages.sh` script so I don't think I should touch that file. I am able to build the package on `aarch_64-darwin` so it is working now. The `diskdev_cmds/default.nix` doesn't even pull the necessary `arm/disklabel.h` file so I don't think that I'm able to fix this without editing it.
