From: "lorenzo-croccolino" <lorenzo-croccolino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mongodb compass crashes when choosing file
Date: Tue, 03 Oct 2023 09:03:04 +0000
Message-ID: <146407.c1744541284@nixpkgs.nixlore.dev>
In-Reply-To: <146407@nixpkgs.nixlore.dev>
References: <146407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146407#issuecomment-1744541284
X-GitHub-Login: lorenzo-croccolino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the same error when I try to export collections. At the moment I click to select where the file will be saved, the software crash and on terminal I got the error below:
`(mongodb-compass:57688): GLib-GIO-ERROR **: 10:59:14.876: No GSettings schemas are installed on the system`

I am running NixOS using Plasma 5 DE.

`nix-shell -p nix-info --run "nix-info -m"`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.3976.32dcb45f66c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
