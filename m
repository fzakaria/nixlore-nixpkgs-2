From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwm: restored config patch interface
Date: Fri, 28 May 2021 19:49:04 +0000
Message-ID: <124776.c850637055@nixpkgs.nixlore.dev>
In-Reply-To: <124776@nixpkgs.nixlore.dev>
References: <124776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124776#issuecomment-850637055
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was just a potential nixos config option available in addition

I agree it can be a good addition, but now is not the time, maybe in another PR for unstable / the next release.

> Getting users used to it as a pattern for enabling, disabling, and later even fixing things for themselves is important.

I agree, so maybe the documentation should still recommend overlays, but when the feature was removed it should have been stubbed out and throw a build time error (like you did for dwm-git). Instead the build succeeded, but upon boot I was in a desktop with default dwm configuration. If I didn't have dmenu or xterm installed I would be stuck. Maybe encouraging the other pattern is good but unless this is fixed, other nixos-stable dwm users will end up on a broken system upon upgrade.
