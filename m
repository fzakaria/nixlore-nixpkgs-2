From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdevil+pkgsMusl: cannot find -ldeflate
Date: Sat, 31 Jul 2021 16:37:05 +0000
Message-ID: <132218.c890372968@nixpkgs.nixlore.dev>
In-Reply-To: <132218@nixpkgs.nixlore.dev>
References: <132218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132218#issuecomment-890372968
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a hard time reproducing this. Building on master, 802d7396dd3d28f3094f8558f24c6bdae0f762e0 (with the python change you mentioned) results in `/nix/store/biqlmhcb4k2bgwb46746ar13a8n4qxh2-libdevil-1.7.8.drv`, which builds fine for me on nixos x86_64.
