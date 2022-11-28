From: "gefla" <gefla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost160 segmentation fault during build
Date: Mon, 28 Nov 2022 21:37:52 +0000
Message-ID: <203080.c1329791738@nixpkgs.nixlore.dev>
In-Reply-To: <203080@nixpkgs.nixlore.dev>
References: <203080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203080#issuecomment-1329791738
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's currently a dependency of mongodb-3_4 and mongodb-3_6. I tried just change that dependency to boost-16x (which currently maps to 1.69), however that breaks the mongodb build.

Nothing in nixpkgs seems to depend on those mongodb versions, so maybe remove those as well?
