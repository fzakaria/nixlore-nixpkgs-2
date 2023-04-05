From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Wed, 05 Apr 2023 23:25:48 +0000
Message-ID: <222254.c1498277355@nixpkgs.nixlore.dev>
In-Reply-To: <222254@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#issuecomment-1498277355
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is on a fresh NixOS install:
![image](https://user-images.githubusercontent.com/277927/230233049-4faa0859-6271-486a-8b8c-2d56cb7cc3dd.png)
I saved the latest default.nix to my home directory, ran`nix-build -E 'with import <nixpkgs> {}; recurseIntoAttrs (python3Packages.callPackage ./default.nix {})'`
and then cd'd to result/bin and ran ./gext install dash-to-panel@jderose9.github.com

It looks like this works. I am happy to add the gobject-introspection though.
