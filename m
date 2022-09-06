From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.caldav: 0.9.0 -> 0.9.1
Date: Tue, 06 Sep 2022 17:19:10 +0000
Message-ID: <175479.c1238445128@nixpkgs.nixlore.dev>
In-Reply-To: <175479@nixpkgs.nixlore.dev>
References: <175479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175479#issuecomment-1238445128
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I'm affected by a bug in v0.9.0 which is causing the iCal calendar integration to fail in Home Assistant. I've validated that it is fixed with v0.9.1, see https://github.com/python-caldav/caldav/issues/171. Currently I'm using a packageOverride to fix it for me, but other users might run into the same regression (worked in 21.11).
