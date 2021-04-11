From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD segfaults on nixos-unstable when spaceNav support is enabled
Date: Sun, 11 Apr 2021 20:46:05 +0000
Message-ID: <115150.c817370110@nixpkgs.nixlore.dev>
In-Reply-To: <115150@nixpkgs.nixlore.dev>
References: <115150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115150#issuecomment-817370110
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure you're still using a freecad with the patched libspnav.  Vanilla libspnav doesn't call sprintf from spnav_open.
