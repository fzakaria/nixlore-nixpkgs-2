From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord update check is not getting disabled on fresh installs
Date: Wed, 15 Feb 2023 21:24:39 +0000
Message-ID: <211197.c1432053496@nixpkgs.nixlore.dev>
In-Reply-To: <211197@nixpkgs.nixlore.dev>
References: <211197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211197#issuecomment-1432053496
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NobbZ Thanks for the `echo {}` workaround, I tried to open discord today for the first time on a new install and it was just telling me I need to upgrade to discord-0.0.25 (0.0.24 is what is packaged) and would offer to let me download a deb or a tarball and then just close.

Doing the echo to make an empty config allowed discord to start and for me to get logged in.

Hopefully this gets addressed so folks don't have to find this issue in order to get going with a fresh install.
