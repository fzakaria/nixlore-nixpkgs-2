From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Semi-automatic replacement fetchPyPi with fetchFromGitHub
Date: Sun, 12 Dec 2021 20:49:16 +0000
Message-ID: <150251.c991967830@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251#issuecomment-991967830
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from the comments from @sternenseemann, which I fully agree with and is reason enough to close this PR there was also the comment from @jonringer:

> And this also doesn't take into account that some packages have more involved processes as part of the sdist, such as doing a node build.

Which made me think.. There is _no way_ you actually tested this change.
While you _might_ have tested the _builds_ you would also need to test the _run time_ behaviour which may not be the same any more if there are missing assets and such.

This change is sweeping and without much regard for the fallout.
