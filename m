From: "pweldon" <pweldon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: guest troubles in Virtualbox after updating host to 22.05
Date: Sat, 25 Jun 2022 03:34:18 +0000
Message-ID: <177911.c1166182597@nixpkgs.nixlore.dev>
In-Reply-To: <177911@nixpkgs.nixlore.dev>
References: <177911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177911#issuecomment-1166182597
X-GitHub-Login: pweldon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same on `unstable`, windows 10 guest fails intermittently and reboots. Sometimes does not even get to the desktop after login screen.

Current broken config:
nix-shell -p nix-info --run "nix-info -m"                          
- system: `"x86_64-linux"`
- host os: `Linux 5.17.15, NixOS, 22.11 (Raccoon), 22.11pre387296.6141b8932a5`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.9.1`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Last config that worked for me:
nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.17.11, NixOS, 22.11 (Raccoon), 22.11pre384129.e0169d7a9d3`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.9.0`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
