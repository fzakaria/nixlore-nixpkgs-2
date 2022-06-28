From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitleaks: 8.8.8 -> 8.8.10
Date: Tue, 28 Jun 2022 13:40:50 +0000
Message-ID: <179419.c1168741376@nixpkgs.nixlore.dev>
In-Reply-To: <179419@nixpkgs.nixlore.dev>
References: <179419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179419#issuecomment-1168741376
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 179419` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gitleaks

I noticed this package creates a binary called `config` which is not documented anywhere. Should it be installed?
(I'm guessing no, since the upstream docker image doesn't install it https://github.com/zricethezav/gitleaks/blob/05c165deb25badc86f276c62248fc4272a6db95e/Dockerfile#L5 )
