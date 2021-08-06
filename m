From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SuperTuxKart crashes unless launched in fullscreen
Date: Fri, 06 Aug 2021 20:35:01 +0000
Message-ID: <132921.c894505115@nixpkgs.nixlore.dev>
In-Reply-To: <132921@nixpkgs.nixlore.dev>
References: <132921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132921#issuecomment-894505115
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to reproduce this bug. It works for me and I even was able to play online multiplayer. The only thing is that kwin doesnt seem to like it (the compositor stops while the game is running and resumes after it stops).

Note: I loaded the game via `nix-shell --run zsh -p superTuxKart` (an alias I have) but I dont believe that this should affect the result.

Edit: just in case it has something to do with the current nixpkgs version, heres my system information
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(root): `"nixos-21.11pre306621.439b1605227"`
 - channels(hqruve): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
