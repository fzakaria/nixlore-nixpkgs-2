From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pathspec: set pyproject format
Date: Sat, 24 Sep 2022 00:39:25 +0000
Message-ID: <190845.c1256817822@nixpkgs.nixlore.dev>
In-Reply-To: <190845@nixpkgs.nixlore.dev>
References: <190845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190845#issuecomment-1256817822
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to add setuptools to nativeBuildInputs?

Yes, great catch! I built this on `staging` to verify, so it took a few hours, but it does fail without it.
