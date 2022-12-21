From: "tom-tubeless" <tom-tubeless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `httpie-3.2.1` on unstable fails to install (tests are failing)
Date: Wed, 21 Dec 2022 14:08:29 +0000
Message-ID: <206976.c1361356566@nixpkgs.nixlore.dev>
In-Reply-To: <206976@nixpkgs.nixlore.dev>
References: <206976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206976#issuecomment-1361356566
X-GitHub-Login: tom-tubeless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I tried `nix flake update` with a `sudo nixos-rebuild switch --upgrade --flake .#hostname` after that, but I still got the error ([log](https://gist.github.com/tom-tubeless/337037fc92893c7991e7399b77299e53)).

```console
~~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.11-zen1, NixOS, 23.05 (Stoat), 23.05.20221209.2dea0f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - channels(lgo): `"nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/user/channels/nixos-unstable`
 ```
