From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Mon, 02 Nov 2020 20:46:14 +0000
Message-ID: <102306.c720714821@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-720714821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 idk, it's what nixpkgs-review did for `nixpkgs-review pr --post-result 102306`

It is basically doing what ofborg labeled here plus minus some. It is rebuilding everything because I needed to change some frameworks which seem to be widely used. Unfortunately I did not yet figure out how to tell nixpkgs-review to only build pyobjc but you can just checkout the branch and build python3Packages.pyobjc which also builds all other modules.
