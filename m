From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.remod-cli: init at 1.0.1
Date: Wed, 27 Sep 2023 00:01:11 +0000
Message-ID: <119589.c1736458919@nixpkgs.nixlore.dev>
In-Reply-To: <119589@nixpkgs.nixlore.dev>
References: <119589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119589#issuecomment-1736458919
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> remod uses yarn, so afaiu it is not a candidate for `buildNpmPackage` based on my reading of #229475

True but you can use `fetchYarnDeps`.
