From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD does not compile on 20.09, seems to be related with pyside2
Date: Sun, 04 Oct 2020 16:52:46 +0000
Message-ID: <98955.c703283545@nixpkgs.nixlore.dev>
In-Reply-To: <98955@nixpkgs.nixlore.dev>
References: <98955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98955#issuecomment-703283545
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this was related to one of the qt version mismatches in the python packages.  Anyhow, 1) the version mismatches have been fixed now, 2) Jon has backported the freecad update to the release channel, and 3) both `freecad` and `freecadStable` build on the `release-20.09` branch.
