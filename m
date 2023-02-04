From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.geojson: 2.5.0 -> 3.0.0
Date: Sat, 04 Feb 2023 16:38:34 +0000
Message-ID: <214533.c1416796308@nixpkgs.nixlore.dev>
In-Reply-To: <214533@nixpkgs.nixlore.dev>
References: <214533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214533#issuecomment-1416796308
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for running `nixpkgs-review`, @mattmelling.

I have only tested `python3`, not `python311` which is currently Python 3.11.1.
Due to a bug (?) in the project's `setup.py`, this version was not supported which I fixed through https://github.com/jazzband/geojson/pull/198.
I have just added a patch to this PR including this fix.

Now `python311packages.geojson` builds and I have just launched a `nixpkgs-review` job myself.
