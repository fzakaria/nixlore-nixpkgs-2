From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Plasma 5.25
Date: Tue, 14 Jun 2022 22:38:52 +0000
Message-ID: <173794.c1155777618@nixpkgs.nixlore.dev>
In-Reply-To: <173794@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794#issuecomment-1155777618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should we retarget this to staging? or is master fine for this update?

Master is fine like always with KDE. Same for frameworks because rebuild amounts get bloated by older qt5 releases.

> I'm getting a segfault trying to open `systemsettings kcm_networkmanagement`. Can anybody confirm?
> 
> Nevermind - this was easily fixed with a `rm -rf ~/.cache/systemsettings` (got that hint from #125545)

We should add a wrapper or set an env to fix this for everyone.
