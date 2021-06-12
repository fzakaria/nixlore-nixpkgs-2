From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ambee: init at 0.2.1
Date: Sat, 12 Jun 2021 13:00:53 +0000
Message-ID: <126326.c860050496@nixpkgs.nixlore.dev>
In-Reply-To: <126326@nixpkgs.nixlore.dev>
References: <126326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126326#issuecomment-860050496
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case you are shipping an broken Home Assistant version.
> 
> Which I definitely don't want to be part of.
> 
> Please remove this package, including all my other packages.
> 
> Thank for respecting my wishes as the author of the source.

Hi! I'd like to understand your concerns a little better:

* Would you be happier if we were using the release tarballs/wheels from your published PyPi releases instead?
* Have you had support load from users of NixOS as a result of this that we haven't seen? That would certainly be unfortunate and is not our intent, but it would be good to know about now.
* Would you be happier if we forked your upstream source to provide our own, or provided a similar Python package with an identical API that we can use as a drop-in replacement?
* Are you aware of similar efforts to package Home Assistant in a manner suitable for other Linux distros, such as Gentoo, that also include your packages (by necessity)? Do you have similar concerns there?

I'm also a little anxious that this thread has the potential to get heated quite quickly, so if you have the time and are willing to it might be worth setting up a quick Jitsi Meet to talk about this. Failing that, maybe we should pull this off into a separate issue thread so we can discuss there instead.
