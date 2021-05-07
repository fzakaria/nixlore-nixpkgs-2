From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kile-wl: add meta.mainProgram
Date: Fri, 07 May 2021 14:42:42 +0000
Message-ID: <122021.c834469970@nixpkgs.nixlore.dev>
In-Reply-To: <122021@nixpkgs.nixlore.dev>
References: <122021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122021#issuecomment-834469970
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this default to pname? I think adding this to every package is redundant and it should default to it if it doesn't already.

It doesn't unfortunately, it counts the `unstable` part as being part of the name.

```
~ ^ nix run nixpkgs#neocomp
error: unable to execute '/nix/store/w2c8likpm908c89wrwkfrfwxgawk6cfd-neocomp-unstable-2021-04-06/bin/neocomp-unstable': No such file or directory
```
