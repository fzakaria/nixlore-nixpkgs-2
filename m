From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnuradio: rewrite
Date: Wed, 07 Oct 2020 11:34:34 +0000
Message-ID: <99685.c704875180@nixpkgs.nixlore.dev>
In-Reply-To: <99685@nixpkgs.nixlore.dev>
References: <99685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99685#issuecomment-704875180
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've updated once more the wrapper to set `QT_PLUGIN_PATH` and `QML2_IMPORT_PATH` as well. Could you please recheck now @wirew0rm ?
> 
> Still the same stacktrace unfortunately :/

I think I'll leave these env vars never the less, just in case. In the meantime, I think the mismatched qt versions issue should be fixed, but it will trigger another rebuild of the `gnuradio-unwrapped`, so spare your CPU :). 

> > What Window manager are you using?
> 
> i3wm, but I've just confirmed that I have Icons on a different machine, so I guess it's related to my configuration.

Likely. I think you should install an icon pack, such as `breeze-icons`.

> I also tried generating C++ instead of python, as the dependency problems seem to come through the python modules, but it does not compile (didn't really expect it to, as the feature is pretty new and I'm not sure where it should get its compile environment from in nix, I guess first priority is getting existing functionality to work and then the new features).

If the qt gui test will pass now, this is worth checking once more, in your own time @wirew0rm . Thanks again for your help.
