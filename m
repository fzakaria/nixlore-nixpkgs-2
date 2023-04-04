From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Tue, 04 Apr 2023 11:53:46 +0000
Message-ID: <224366.c1495842686@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1495842686
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fixed the rust build, for some reason on my local branch I could use cargoDeps but got yelled at by the build system after rebasing and I hadn't noticed. Should properly build now.
- added a changelog note. I checked the users db was compatible back with the ankisyncd version that was packaged in nixos, so while the config format changes the user-level disruption shouldn't be big even if the data itself is considered incompatible (didn't check that, I'd assume it is compatible if the client protocol is still supported, but no longer have an old client around to check...)
- removed the old python ankisyncd and renamed ankisyncd-rs to ankisyncd so it's (almost) a drop in replacement

Sorry for double push notification I fumbled a bit with a rebase on the cargolock change.
