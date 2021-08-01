From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput module failing to load, wanted `GLIBC_2.32` but have `glibc 2.31`
Date: Sun, 01 Aug 2021 01:35:44 +0000
Message-ID: <101457.c890429935@nixpkgs.nixlore.dev>
In-Reply-To: <101457@nixpkgs.nixlore.dev>
References: <101457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101457#issuecomment-890429935
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If home-manager has installed your sway, but NixOS has your OpenGL, there can be a mismatch. Try to run `/run/current-system/sw/bin/sway` instead of `/home/$USER/.nix-profile/bin/sway`
