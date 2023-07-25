From: "SkyLeite" <SkyLeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcl: can't find tzdata
Date: Tue, 25 Jul 2023 21:53:26 +0000
Message-ID: <243831.c1650611986@nixpkgs.nixlore.dev>
In-Reply-To: <243831@nixpkgs.nixlore.dev>
References: <243831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243831#issuecomment-1650611986
X-GitHub-Login: SkyLeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into a similar issue with Golang. It looks for the `zoneinfo` directory in those same paths, which are not included in NixOS. Looking at [this page](https://www.unix.com/man-page/linux/4/zoneinfo/), it seems like `/etc/zoneinfo` is non-standard. I feel like symlinking `/etc/zoneinfo` to `/usr/share/zoneinfo` by default makes sense
