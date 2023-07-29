From: "inyourfoss" <inyourfoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alsa-scarlett-gui: fixed desktop entry
Date: Sat, 29 Jul 2023 22:16:30 +0000
Message-ID: <245260.c1656931395@nixpkgs.nixlore.dev>
In-Reply-To: <245260@nixpkgs.nixlore.dev>
References: <245260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245260#issuecomment-1656931395
X-GitHub-Login: inyourfoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: @SuperSandro2000 @SebTM 
I added a new commit ef76346c3f74aa58b521372f9fe1cdab9f78137c that manipulates the desktop entry file using "substituteInPlace".

During testing I realized it would be best to have the absolute paths to the executable in the nix store.
Since in my testing KDE Plasma had issues picking up the desktop entry containing the relative path.

I think that might be the more robust solution.

Cinnamon, Gnome and XFCE were working either way.
