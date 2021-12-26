From: "JulesdeCube" <JulesdeCube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-manager: 2021-03-21 -> 2021-09-13
Date: Sun, 26 Dec 2021 14:42:53 +0000
Message-ID: <139980.c1001193605@nixpkgs.nixlore.dev>
In-Reply-To: <139980@nixpkgs.nixlore.dev>
References: <139980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139980#issuecomment-1001193605
X-GitHub-Login: JulesdeCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this package used anywhere? When you add HM it installs this script itself from its own repo if i recall correctly?
> 
> (I use flakes and HM is set up to switch when I do nixos-rebuild)

you don't want to rebuild all your system each time you want to modify a color in your config file.

this is a little comparison between each one:
- `nixos-rebuild switch` (without home-manager): 6s
- `home-manager switch`: 3s

you triple the time require to change config. this is very annoying to iterate rapidly over a config file.
