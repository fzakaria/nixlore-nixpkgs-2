From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-cli: mark unfree
Date: Wed, 20 Sep 2023 20:40:51 +0000
Message-ID: <256356.c1728396831@nixpkgs.nixlore.dev>
In-Reply-To: <256356@nixpkgs.nixlore.dev>
References: <256356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256356#issuecomment-1728396831
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want we can stick with the old version. Please package it using `fetchYarnDeps` and remove it from `nodePackages` in that case.
Anyway, what's currently packaged is unfree so this should be merged before such a change is made.
