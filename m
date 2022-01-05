From: "anttisoikkeli" <anttisoikkeli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: 1.8-850 -> 1.8-880
Date: Wed, 05 Jan 2022 19:53:06 +0000
Message-ID: <152251.c1006030661@nixpkgs.nixlore.dev>
In-Reply-To: <152251@nixpkgs.nixlore.dev>
References: <152251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152251#issuecomment-1006030661
X-GitHub-Login: anttisoikkeli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Steell did you actually test to connect to it? Mine is running as well, but my Roon Remote fails to connect to it.

Tested on Android (Note 10 Plus) and iPad (2019 model) and both have latest version of Roon Remote. Android gives Connecting/Connection failed -loop and iPad can't even find it. Systemctl tells me that it's running on 1.8-880. Nothing has changed in the system lately.

I'm 98% certain that this relates to the new version of roon-server somehow. I'm guessing that adding libtasn1 isn't enough after all and some missing library is now failing silently or then the new version needs some new open ports.

Ping @lovesegfault as well.

Sorry for reacting this late, but I haven't been able to play with this before now.
