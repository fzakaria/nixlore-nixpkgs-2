From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Puddletag fails to run
Date: Mon, 30 Jan 2023 20:51:34 +0000
Message-ID: <212738.c1409314119@nixpkgs.nixlore.dev>
In-Reply-To: <212738@nixpkgs.nixlore.dev>
References: <212738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212738#issuecomment-1409314119
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
pkgs.puddletag.overrideAttrs (old: { preFixup = (old.preFixup or "") + "\nwrapQtApp $out/bin/puddletag"; })
```
runs fine for me.
