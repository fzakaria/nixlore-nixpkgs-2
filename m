From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr-68: drop
Date: Thu, 10 Sep 2020 19:06:27 +0000
Message-ID: <97612.c690634510@nixpkgs.nixlore.dev>
In-Reply-To: <97612@nixpkgs.nixlore.dev>
References: <97612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97612#issuecomment-690634510
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, this is the only use of `nss_3_44` in nixpkgs.

I thought I checked this… turns out, Thunderbird is using this as of a62d988aeba98dfeb9d6ff7c989bf15db54dee10.
@taku0 does Thunderbird 68.x not compile with more modern NSS, either?
