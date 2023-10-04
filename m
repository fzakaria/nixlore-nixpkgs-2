From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.0.4 -> 1.0.6
Date: Wed, 04 Oct 2023 12:16:21 +0000
Message-ID: <258794.c1746757817@nixpkgs.nixlore.dev>
In-Reply-To: <258794@nixpkgs.nixlore.dev>
References: <258794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258794#issuecomment-1746757817
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up I'll be away most of the day if 1.0.6 drops. If it drops this even though I'll keep my eye out and get this PR updated.

> I'm still quite new to nixos and that file doesn't work as is and i don't know how to adapt it to make it work in my computer, 

@Exaltia normally I would use an [Overlay](https://nixos.wiki/wiki/Overlays) to build a package with a different version. However I'm not sure if that would work for `xivlauncher` due to `deps.nix` which also needs to change each update.


> neither do i know how to use the forked repo as a nixpkgs source for my computer

For myself right now I had to build and test the binary as a part of making this update. When I was learning how to add and modify nixpkgs [this](https://ryantm.github.io/nixpkgs/contributing/quick-start/#chap-quick-start) was a good resource. You could technically clone my fork and use `nix-env` as described on that page to install 1.0.5.

Hopefully though we can just get this merged in soon once 1.0.6 drops.
