From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyobjc: repackage 7.1
Date: Mon, 12 Apr 2021 00:15:33 +0000
Message-ID: <118854.c817399920@nixpkgs.nixlore.dev>
In-Reply-To: <118854@nixpkgs.nixlore.dev>
References: <118854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118854#issuecomment-817399920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, this is right. I think we need to strike a balance, though, between polluting the python3Packages namespace too much and doing something similar to this, where we nest the subpackages. Maybe we want a pyobjc namespace instead.

We should pollute it because otherwise it is not easy for people to discover all those packages and for automated tools it would require an exception.
