From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: 1.1.26.501.gbe11e53b-15 -> 1.1.42.622.gbd112320-37
Date: Fri, 09 Oct 2020 07:51:00 +0000
Message-ID: <99924.c706029531@nixpkgs.nixlore.dev>
In-Reply-To: <99924@nixpkgs.nixlore.dev>
References: <99924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99924#issuecomment-706029531
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela `nix-shell -p` always uses the `nixpkgs` from `NIX_PATH`. To open a shell with a package from your branch you have to do sth. like this:

```
$ nix-shell -I nixpkgs=/home/skainswo/dev/nixpkgs -p spotify
```
