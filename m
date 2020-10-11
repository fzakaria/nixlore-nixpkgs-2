From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zeroad/0ad crashes when starting
Date: Sun, 11 Oct 2020 17:27:31 +0000
Message-ID: <100256.c706738551@nixpkgs.nixlore.dev>
In-Reply-To: <100256@nixpkgs.nixlore.dev>
References: <100256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100256#issuecomment-706738551
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine for me.

[nix-shell:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.19-rt11, NixOS, 21.03pre246062.420f89ceb26 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(milan): `"nixos-20.09pre222973.7c399a4ee08, nixos-19.09-19.09.2469.e6d222fc0dd, nixos-20.03-20.03.1589.9137f05564e"`
 - channels(root): `"nixos-21.03pre246062.420f89ceb26, nixos-19.09-19.09.2522.75f4ba05c63, nixos-20.03-20.03.3107.067d8e6c9f4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
