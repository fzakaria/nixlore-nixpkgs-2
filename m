From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.catboost: 1.0.5 -> 1.1.1, use ya.make
Date: Wed, 15 Feb 2023 03:06:44 +0000
Message-ID: <208317.c1430687350@nixpkgs.nixlore.dev>
In-Reply-To: <208317@nixpkgs.nixlore.dev>
References: <208317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208317#issuecomment-1430687350
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the background, @PlushBeaver. If we were to add the additional outputs for R, spark, java, etc... should the package stay in python-modules or move somewhere else, e.g. python applications? I'm not familiar with the standards in python-modules and whether we'd be permitted to have the extra stuff live here. I'd prefer to keep the build together to match binary functionality (e.g. CUDA support) and versions. Less work to maintain, too.
