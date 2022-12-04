From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.poetry is broken on unstable
Date: Sun, 04 Dec 2022 17:49:57 +0000
Message-ID: <204494.c1336477384@nixpkgs.nixlore.dev>
In-Reply-To: <204494@nixpkgs.nixlore.dev>
References: <204494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204494#issuecomment-1336477384
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `poetry.lock` file contains a hash of itself that makes it impossible to patch using `fetchpatch` to pull in the necessary changes. I opened https://github.com/python-poetry/poetry/discussions/7142 to discuss it.

I use this package locally to manage a non-nix Python project just to provide this as a dev dependency, so I'm personally impacted and invested in fixing this :)

In this specific case, unless there is a greater urgency, I think we can wait for a new release in https://github.com/python-poetry/poetry/pull/7137.
