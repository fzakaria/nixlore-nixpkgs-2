From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.nbclient: fix tests
Date: Wed, 11 May 2022 00:43:44 +0000
Message-ID: <171712.c1123053724@nixpkgs.nixlore.dev>
In-Reply-To: <171712@nixpkgs.nixlore.dev>
References: <171712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171712#issuecomment-1123053724
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened https://github.com/NixOS/nixpkgs/issues/172411 for the pydeck errors (there is an upstream fix) and https://github.com/NixOS/nixpkgs/issues/172420 for the phik error. The latter has something to do with scikit-build. I tried adding it to the arguments, etc. and it got a little further but it looks like this section it its setup.py https://github.com/KaveIO/PhiK/blob/master/setup.py#L131 needs to be patched.
