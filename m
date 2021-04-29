From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Thu, 29 Apr 2021 17:06:55 +0000
Message-ID: <117081.c829437113@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-829437113
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>GNOME 40

>`desktopManager.gnome3`

i argued in the iso name discussion that the 3 is an implementation detail the end user don't have to see. they just want gnome and should get gnome. now we have the situation that the user enables `gnome3` but gets GNOME 40. that is inconsistent and therefore a quality issue

when it's not planned to offer multiple gnome versions, i suggest to just call it `desktopManager.gnome` now instead of changing it to `desktopManager.gnome40`
