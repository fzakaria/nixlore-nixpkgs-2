From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Wed, 29 Jun 2022 00:39:56 +0000
Message-ID: <179159.c1169416904@nixpkgs.nixlore.dev>
In-Reply-To: <179159@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#issuecomment-1169416904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> breakage _you introduced_

This just reflects upstreams support status and the issue that is open for 2.5 years. This already used many maintainer hours in some downstream packages where tests mysteriously broke because of this. Still I just used yet another hour for a proprietary OS that I don't even use. 

---

~~Since I can't push to your branch I need to open a new PR. Also reverting #179181 in its entirety there. So moving this to #179505~~

Can't do that yet because master wasn't merged into staging, yet.


Also would love to know if that even builds on darwin but currently cmake boot is broken. Lets see later if it actually works.
