From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix manual build -- blocks nixpkgs-unstable
Date: Wed, 17 Jun 2020 21:04:57 +0000
Message-ID: <90689.c645624145@nixpkgs.nixlore.dev>
In-Reply-To: <90689@nixpkgs.nixlore.dev>
References: <90689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90689#issuecomment-645624145
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very sorry that this happened, for future reference, what would be the best way to check that changes to the documentation have not broken anything?

I usually do `nix-build doc` and check the result with `firefox result/share/doc/nixpkgs/manual.html`.
