From: "dandanua" <dandanua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hugin crashes
Date: Thu, 31 Aug 2023 13:41:15 +0000
Message-ID: <218452.c1701062763@nixpkgs.nixlore.dev>
In-Reply-To: <218452@nixpkgs.nixlore.dev>
References: <218452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218452#issuecomment-1701062763
X-GitHub-Login: dandanua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it must be a different problem. When I run it from nix-shell it crashes with 
```
hugin

(hugin:45778): Gtk-CRITICAL **: 16:14:09.585: gtk_widget_set_size_request: assertion 'height >= -1' failed
```

Metadata
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.119, NixOS, 22.11 (Raccoon), 22.11.4773.ea4c80b39be4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
