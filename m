From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: Auto-Type feature not available
Date: Tue, 16 Mar 2021 11:12:56 +0000
Message-ID: <94715.c800169562@nixpkgs.nixlore.dev>
In-Reply-To: <94715@nixpkgs.nixlore.dev>
References: <94715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94715#issuecomment-800169562
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mythsunwind 

I cannot reproduce this on my machine. Auto-type works for me. My system:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre252083.2deeb58f494 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"musnix, nixos-21.03pre268206.536fe36e23a, nixos-hardware"`
 - channels(turion): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Possibly you could try to update your system and see whether bug persists? Also, what window manager do you use? Are you in KDE?

I believe that this is not a specific bug in keepassxc, but rather in the nixpkgs-Qt story in general. There have been bugs in the past with Qt introducing state in home directories and whatnot. Perhaps @ttuegel can share his wisdom what to look out for?
