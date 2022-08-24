From: "meck" <meck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: use buildFHSUserEnvBubblewrap
Date: Wed, 24 Aug 2022 19:25:42 +0000
Message-ID: <187344.c1226148610@nixpkgs.nixlore.dev>
In-Reply-To: <187344@nixpkgs.nixlore.dev>
References: <187344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187344#issuecomment-1226148610
X-GitHub-Login: meck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For info the diagnose seems correct Plex seems to leave a file called `plexmediaserver.pid` in its data directory and this contains a `2` when this happens, Deleting it fixes the problem. We could delete it after exiting plex in the FHSenv script. But sharing the PID namespace seems more correct :thumbsup:
