From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.boxx: 0.9.10 -> 0.9.11
Date: Tue, 05 Apr 2022 21:11:25 +0000
Message-ID: <167402.c1089355687@nixpkgs.nixlore.dev>
In-Reply-To: <167402@nixpkgs.nixlore.dev>
References: <167402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167402#issuecomment-1089355687
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on python 3.10 because `python310Packages.fn` fails to build.

Can be kinda pointless to make it work on python 3.10 because it was initially added for blender and blender uses python 3.9.

Otherwise LGTM :+1:
