From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm: 3.34.1 -> 3.36.3
Date: Wed, 05 Aug 2020 18:41:53 +0000
Message-ID: <94656.c669390801@nixpkgs.nixlore.dev>
In-Reply-To: <94656@nixpkgs.nixlore.dev>
References: <94656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94656#issuecomment-669390801
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to mention we had an issue in lightdm where plymouth had to be hardcoded https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/display-managers/lightdm/default.nix#L95. Not sure if that will spark the same issue here though, but I think it's possible to be likely.
