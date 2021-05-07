From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dask-image ignore more flake8 failures
Date: Fri, 07 May 2021 20:08:34 +0000
Message-ID: <122101.r654830060@nixpkgs.nixlore.dev>
In-Reply-To: <122101@nixpkgs.nixlore.dev>
References: <122101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122101#pullrequestreview-654830060
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please disable flake8 tests completely, remove `nativeBuildInputs`, and use `pytestCheckHook`.
