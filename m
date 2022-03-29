From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seatd: honor systemdSupport attr
Date: Tue, 29 Mar 2022 10:26:44 +0000
Message-ID: <160967.c1081700993@nixpkgs.nixlore.dev>
In-Reply-To: <160967@nixpkgs.nixlore.dev>
References: <160967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160967#issuecomment-1081700993
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The new seatd is able to figure out the correct flags simply from what's visble in the build environment (`buildInputs`) when you pass `-Dauto_features=auto`.
> > I assume that this arrangement is preferred for nixpkgs.
> 
> We are passing `-Dauto_features=enabled` intentionally, to make builds fail loudly when something is not as expected:
> 
> https://github.com/NixOS/nixpkgs/blob/cd8d9556208b9f31c3e8695acd13755d206fa849/pkgs/development/tools/build-managers/meson/setup-hook.sh#L15

Okay, I have pushed an additional commit which reverts the use of `-Dauto_features=auto`.
