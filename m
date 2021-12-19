From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: create symlinks for blas and lapack static archives
Date: Sun, 19 Dec 2021 12:20:04 +0000
Message-ID: <151049.c997382851@nixpkgs.nixlore.dev>
In-Reply-To: <151049@nixpkgs.nixlore.dev>
References: <151049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151049#issuecomment-997382851
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ you'll have much less package rebuilds once  #151253 is merged, as matplotlib (which uses numpy, which uses openblas) won't be necessary in ipython, and shouldn't trigger a rebuild of the world..
