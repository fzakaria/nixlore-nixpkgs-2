From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mono 6.10 (existing mono is 6.0, outdated)
Date: Mon, 13 Jul 2020 08:19:45 +0000
Message-ID: <92984.c657401391@nixpkgs.nixlore.dev>
In-Reply-To: <92984@nixpkgs.nixlore.dev>
References: <92984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92984#issuecomment-657401391
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the packages for mono5 and mono6 here: https://github.com/NixOS/nixpkgs/pull/93043
You could test with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 93043"` or from my branch: https://github.com/dasj19/nixpkgs/tree/mono6-update

```
git clone git@github.com:dasj19/nixpkgs.git
git checkout mono6-update
nixos-rebuild switch -I nixpkgs=/path/to/clonedd/dasj19/repo
```
