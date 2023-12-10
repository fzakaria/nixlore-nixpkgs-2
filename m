From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python-matter-server` missing runtime dependencies in nixpkgs-unstable.
Date: Sun, 10 Dec 2023 23:38:39 +0000
Message-ID: <255774.c1849128185@nixpkgs.nixlore.dev>
In-Reply-To: <255774@nixpkgs.nixlore.dev>
References: <255774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255774#issuecomment-1849128185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also building things from the `connectedhomeip` is problematic, since the full source checkout is a whopping 27 GB, while our current output limit is 3 GB.

I was double checking this and with submodules I got like 12 GB which is still insane. Also we are charting really deep into horrible enterprise software with horrible practices. So even if we could hack around this limit, fetch each submodule and then symlink them together, we would still need to fight the next steps already teasered.
