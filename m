From: "pgarrison" <pgarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: physlock doesn't work with suspend-then-hibernate
Date: Tue, 21 Jun 2022 07:58:02 +0000
Message-ID: <163377.c1161395458@nixpkgs.nixlore.dev>
In-Reply-To: <163377@nixpkgs.nixlore.dev>
References: <163377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163377#issuecomment-1161395458
X-GitHub-Login: pgarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having this issue, just as described. (It seems to affect hybrid-sleep as well)

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.11 (Raccoon), 22.11.20220618.e0a4226`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
