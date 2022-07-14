From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gohugo can't start
Date: Thu, 14 Jul 2022 13:37:30 +0000
Message-ID: <181113.c1184459940@nixpkgs.nixlore.dev>
In-Reply-To: <181113@nixpkgs.nixlore.dev>
References: <181113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181113#issuecomment-1184459940
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So my system is based on unstable, 1ffba9f2f68 (also x86_64), but in the above tests I was running `nix run nixpkgs#hugo server` that should download the latest nixpkgs version I guess. When I try with nix-shell, I'm not sure which channel is actually chosen by nix-shell, but in case it helps:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - channels(me): `"home-manager, local-nixos-unstable, local-nixpkgs-unstable, nixgl, nixos-20-03-20.03, nixos-unstable, test"`
 - channels(root): `"nixos-21.11pre325514.a4bf4434570"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
