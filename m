From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyerfa: Fix cross compilation
Date: Fri, 25 Aug 2023 11:26:41 +0000
Message-ID: <249111.c1693209489@nixpkgs.nixlore.dev>
In-Reply-To: <249111@nixpkgs.nixlore.dev>
References: <249111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249111#issuecomment-1693209489
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So instead of removing `oldest-supported-numpy` I need to have both `oldest-supported-numpy` and `numpy`? But wouldn't that mean that the newer version of `numpy` would conflict with `oldest-supported-numpy` here? Maybe `oldest-supported-numpy` should use `propagatedBuildInputs`?
