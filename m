From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Tue, 21 Feb 2023 13:23:30 +0000
Message-ID: <204005.c1438485410@nixpkgs.nixlore.dev>
In-Reply-To: <204005@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#issuecomment-1438485410
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * It then tries to redirect me, I guess back to the hub application itself, but that doesn't seem to work
> Is there something I can do to make the sign-in work from this nix-shell so I can test further?

I guess for that you may have to install it really, so that your host browser (or rather `xdg-open`) knows where to find the desktop file of unity-hub

>  It seems it picked up the unity installs I installed through the flatpak image. And opening a project with those worked.
I also installed a new version of Unity and created a new project with that, and that worked as well.

Yes Unity is installed in the home directory at `~/Unity` that's why the flatpak package and this can share the same package.
