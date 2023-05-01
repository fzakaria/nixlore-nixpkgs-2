From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dwl
Date: Mon, 01 May 2023 08:26:04 +0000
Message-ID: <228706.c1529480064@nixpkgs.nixlore.dev>
In-Reply-To: <228706@nixpkgs.nixlore.dev>
References: <228706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228706#issuecomment-1529480064
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never used home-manager, but if you just use `/etc/nixos/configuration.nix`
```
sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixpkgs-unstable
sudo nix-channel --update
```
then in /etc/nixos/configuration.nix

`programs.sway.enable = true`
 `programs.sway.package = (import <nixpkgs-unstable> {}).sway;`

feel free to reach me out on discourse
