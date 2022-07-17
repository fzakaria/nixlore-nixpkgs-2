From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: build with Apple SDK 11.0, drop awful patches
Date: Sun, 17 Jul 2022 17:54:08 +0000
Message-ID: <181862.c1186580346@nixpkgs.nixlore.dev>
In-Reply-To: <181862@nixpkgs.nixlore.dev>
References: <181862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181862#issuecomment-1186580346
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure what is this supposed to achieve. The qt515 already works on darwin except for qtwebengine, but I assume you don't plan to fix the latter.
> 
> It doesn't after updating to the latest KDE patchsets, which fix a lot of Wayland issues on Linux.

How can one see the issue? It's not on Hydra:
https://hydra.nixos.org/job/nixpkgs/trunk/qt515.qtbase.x86_64-darwin
