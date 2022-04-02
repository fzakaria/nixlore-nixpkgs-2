From: "mannp" <mannp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.6.7 -> 1.6.8
Date: Sat, 02 Apr 2022 15:44:39 +0000
Message-ID: <166927.c1086665164@nixpkgs.nixlore.dev>
In-Reply-To: <166927@nixpkgs.nixlore.dev>
References: <166927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166927#issuecomment-1086665164
X-GitHub-Login: mannp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update opens and allows manipulation of an existing volume.

'About' now shows the version 👍🏻 and not sure how to test the icons appearing in gnome, but I see your code adding it back and will test on release.

Result of `nixpkgs-review pr 166927` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cryptomator
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.18, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"home-manager, nixos, nixos-unstable-small"`
 - channels(local): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
