From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: add config for associations between mimetypes and applications
Date: Fri, 23 Apr 2021 12:27:23 +0000
Message-ID: <120087.c825623290@nixpkgs.nixlore.dev>
In-Reply-To: <120087@nixpkgs.nixlore.dev>
References: <120087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120087#issuecomment-825623290
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a lot of soft-enabling based on settings in nixpkgs already.
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/dconf.nix#L51
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/systemd-nspawn.nix#L118
```sh
rg 'config =.*mkIf.*!=' **/*.nix
```
