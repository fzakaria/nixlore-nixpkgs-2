From: "slashformotion" <slashformotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: todoist-electron : App doesnt open browser while login
Date: Sun, 04 Feb 2024 20:02:30 +0000
Message-ID: <166202.c1925898280@nixpkgs.nixlore.dev>
In-Reply-To: <166202@nixpkgs.nixlore.dev>
References: <166202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166202#issuecomment-1925898280
X-GitHub-Login: slashformotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not work even with xdg-utils installed. 

I found this post on the forum mentioning the issue https://discourse.nixos.org/t/opening-links-in-todoist-electron-app/17774

```
➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 23.11 (Tapir), 23.11.20240131.53fbe41`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
