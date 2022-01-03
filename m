From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.orftvthek: init at 0.12.3-1
Date: Mon, 03 Jan 2022 13:40:25 +0000
Message-ID: <153245.c1004099834@nixpkgs.nixlore.dev>
In-Reply-To: <153245@nixpkgs.nixlore.dev>
References: <153245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153245#issuecomment-1004099834
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does the update script do by the way? Is this line required to enable automatic updates for Nixpkgs?

Yes. This allows the nixpkgs update script to update these 2 packages because they use a special release method. The bot runs this script and automatically updates for us.

> Further, I do not really understand the difference between Python dependencies, and Kodi modules providing Python dependencies. 

`kodi` developers repackage almost every `python` library they use. I assume mostly so their package manager understands how to do dependency management with them 🤷‍♂️

> Is it possible to add a Python dependency not packaged as a Kodi dependency?

Yes. I am left with the impression that most of the efforts here are a bit redundant in one sense, but remember that `kodi` started as a piece of software running on an ancient xbox, so they had to solve a ton of problems on their own without assuming a "real" OS to depend on. It isn't worth swimming against the current here when we have such great tooling to package these dependencies and keep them up to date automatically.

> Thank you again for your fast replies and your work!

You're very welcome. If you have other addons you find useful please don't hesitate to ask questions or for help if you package them for nixpkgs!
