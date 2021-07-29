From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MultiMC package violates trademark requirements
Date: Thu, 29 Jul 2021 19:07:09 +0000
Message-ID: <131983.c889389032@nixpkgs.nixlore.dev>
In-Reply-To: <131983@nixpkgs.nixlore.dev>
References: <131983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131983#issuecomment-889389032
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package was updated only a month ago, and is already outdated, as the latest versions of the game require a newer version of Java.

This package deliberately allows the user to select between jdk 16 and jdk 8 and prefers jdk 16 by default, not sure what you're trying to imply here.

> Source-based packages like this which have to disable the auto-updater prevent this from happening, and they usually don't get updated frequently enough to keep up with the constant changes necessary to keep this software working.

Automatic updaters are against the very spirit of pinned dependencies and should never be included in nixpkgs unless the software being packaged's autoupdater cannot be disabled and has to be worked around (i.e. steam).

> We don't want to support modified or outdated versions of the software.

Like I said, I am open to re-branding the package if I don't have to maintain a non-trivial patch to do so. Until then, we will proceed by disabling binary caching and comply with the Apache 2.0 license terms.
