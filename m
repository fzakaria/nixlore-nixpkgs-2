From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: 1.5.5 -> 1.5.6.1
Date: Fri, 13 Nov 2020 19:13:39 +0000
Message-ID: <103601.c726983169@nixpkgs.nixlore.dev>
In-Reply-To: <103601@nixpkgs.nixlore.dev>
References: <103601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103601#issuecomment-726983169
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

heh I was already looking at it. :D I can confirm the bug that was there is not there now!

I did notice this now though idk if it's our fault or theirs. The ICC errors showed up on a previous version too and from what I can tell is they have images with bad color profiles so not our fault (though might be related/dependent on/caused by specific Qt versions).
```
pathForIcon: Unable to load icon /nix/store/n6dn9xaxzk08zm1nmr7phq8qgcallbb4-scribus-1.5.6/share/scribus/icons/1_5_1/lab.png: File not found
pathForIcon: Unable to load icon /nix/store/n6dn9xaxzk08zm1nmr7phq8qgcallbb4-scribus-1.5.6/share/scribus/icons/1_5_1/spot.png: File not found
pathForIcon: Unable to load icon /nix/store/n6dn9xaxzk08zm1nmr7phq8qgcallbb4-scribus-1.5.6/share/scribus/icons/1_5_1/register.png: File not found
qt.gui.icc: Unsupported ICC profile class 70727472
qt.gui.icc: fromIccProfile: failed general sanity check
QPngHandler: Failed to parse ICC profile
```
