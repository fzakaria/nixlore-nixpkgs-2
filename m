From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 31.4.0 -> 31.4.1.1
Date: Sat, 03 Dec 2022 20:28:42 +0000
Message-ID: <204336.c1336252606@nixpkgs.nixlore.dev>
In-Reply-To: <204336@nixpkgs.nixlore.dev>
References: <204336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204336#issuecomment-1336252606
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any news about Python 2.x dependency?

No plans to divert attention towards getting rid of python2, unless someone with the necessary knowledge were to do it for them. [2 devs on the forum](https://forum.palemoon.org/viewtopic.php?f=62&t=28863&p=232314&hilit=python#p232305), 2022-09-27/28:

> [Compared to SeaMonkey] we have no real offers of help [for migrating py2 -> py3], and also parts of the build system that Mozilla never updated for Python 3 that we still need. So while we could probably take some of what we need from SeaMonkey and Mozilla, I'm not sure it would be enough to port over the pieces they never updated to Python 3 that we still need, like the XPIDL stuff, etc.

> [M]ost of the main people working on this codebase don't really understand Python beyond what we've learned tinkering around with the build system, and most of that is 2.x. That is to say, we effectively have no experience with Python 3.x and only know a little about Python 2.x in the context of the build system.

> And unlike [the PSF], we can't dedicate 100% of our time to fixing python things, because we have other, more important things to do than rewriting our entire build system constantly. We use it as a tool, and our main work has little to nothing to do with python development.


~~If~~ When push comes to shove with regards to #201859, I guess we'll have to package the prebuilt binaries.
