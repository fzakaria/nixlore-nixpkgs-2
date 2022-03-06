From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-fonts: remove
Date: Sun, 06 Mar 2022 08:08:47 +0000
Message-ID: <161922.c1059915957@nixpkgs.nixlore.dev>
In-Reply-To: <161922@nixpkgs.nixlore.dev>
References: <161922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161922#issuecomment-1059915957
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Needs a throw in aliases.nix

Where do I add it? If I add it to `pkgs/top-level/aliases.nix` I get this error:
```
nix-repl> pkgs.steam
error: Alias steamPackages is still in all-packages.nix
```
