From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.0.27 -> 8.0.28
Date: Wed, 17 Mar 2021 22:59:46 +0000
Message-ID: <116675.r614853449@nixpkgs.nixlore.dev>
In-Reply-To: <116675@nixpkgs.nixlore.dev>
References: <116675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116675#pullrequestreview-614853449
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://user-images.githubusercontent.com/641278/111549606-d6751f00-8752-11eb-8b5d-dd61aa501d80.png)

I downloaded the binary fro r-ryantm's cachix and launched it. When you hit the 'Visit 1Password.com to Sign In' link, it doesn't do anything and I see a segfault in the stderr.

-----

When I run `nix-shell -p _1password-gui --command 1password` from my system, I do do not see the same behavior. Clicking on the 'Visit 1Password.com to Sign In' link does work with this version. The working version is `/nix/store/pvw9a10b2i0dmy75vll8q88mcrjnxf9c-1password-0.9.9-3/bin/1password`. I'm not sure how the 1password versions work at all -- it seems like a big jump from 0.9.9-3 to 8.0.28? FWIW, my system is:


 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.18, NixOS, 20.09.3341.df8e3bd1109 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3341.df8e3bd1109"`
 - channels(mcgibbon): `"home-manager-20.09, nixpkgs-unstable-21.05pre275813.c5147860e23"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
