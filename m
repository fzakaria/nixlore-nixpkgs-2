From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: use qt-5 mkDerivation for wrapQtAppsHook
Date: Thu, 24 Sep 2020 09:02:19 +0000
Message-ID: <96985.c698216102@nixpkgs.nixlore.dev>
In-Reply-To: <96985@nixpkgs.nixlore.dev>
References: <96985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96985#issuecomment-698216102
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this briefly on Darwin (also on NixOS) and I get a working Octave.  For Darwin I had to cherry-pick 8e4e38cdcdc5f2be6875e6506d0789e9e5411ea6 from staging to get a working build (it hasn't made it to master yet).

Just to briefly summarise the state of Octave on Darwin (at least from my brief testing, I don't use Darwin day-to-day): with the above fix the GUI works as long as you run with `octave --force-gui`, and as I mentioned basic editing/calculations/plotting seem to work.  There are issues with the system menus sometimes not working, and it tends to hang/crash on exit.  I imagine these issues might be improved via a Qt upgrade, but I haven't tried that.
