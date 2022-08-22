From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Mon, 22 Aug 2022 19:52:39 +0000
Message-ID: <187775.c1222865976@nixpkgs.nixlore.dev>
In-Reply-To: <187775@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#issuecomment-1222865976
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukegb wondering if it's related to how I used mkYarnPackage inside buildGoModule -- not sure if there's a better way to do it. https://github.com/NixOS/nixpkgs/blob/5b87ad206fbe4a2e32a4214ef138744d85d46827/pkgs/servers/http/pomerium/default.nix#L28-L41

maybe something like was done in https://github.com/NixOS/nixpkgs/pull/178441 would work -- will give it a shot.
