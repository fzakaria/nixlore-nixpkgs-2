From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.12.0 -> 1.14.0
Date: Tue, 06 Oct 2020 18:38:48 +0000
Message-ID: <93048.c704473745@nixpkgs.nixlore.dev>
In-Reply-To: <93048@nixpkgs.nixlore.dev>
References: <93048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93048#issuecomment-704473745
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I concur:
```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 93048"
...
6 package marked as broken and skipped:
libsForQt5.vlc libsForQt512.vlc libsForQt514.vlc retroshare retroshare06 ring-daemon

4 package failed to build:
amule amuleDaemon gmrender-resurrect obs-ndi
```

I checked against a more recent master build which render the same results (so i updated that diff).
