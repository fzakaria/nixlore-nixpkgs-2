From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Sat, 19 Feb 2022 23:57:24 +0000
Message-ID: <160972.c1046126855@nixpkgs.nixlore.dev>
In-Reply-To: <160972@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#issuecomment-1046126855
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't evaluate because you haven't added the basu dependency.  (Do we even have a package?)

But either way, I think systemd will still be linked by dependencies?  Do they all have options to disable systemd already?  Otherwise I'm not sure what the benefit is.
