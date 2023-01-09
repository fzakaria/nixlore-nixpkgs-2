From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: R Package Support
Date: Mon, 09 Jan 2023 22:18:47 +0000
Message-ID: <208446.c1376408320@nixpkgs.nixlore.dev>
In-Reply-To: <208446@nixpkgs.nixlore.dev>
References: <208446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208446#issuecomment-1376408320
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo, @cfhammill - I'd like to add the GPU version of xgboost to rpackages, but xgboost has a custom builder. This PR uses that builder to create the R Package. The result is usable, if I add it to the libPath directly from the nix store, but I'm not sure how it can be added to the existing r-modules infrastructure which is tuned specifically for cran and bioc. Any ideas would be appreciated!
