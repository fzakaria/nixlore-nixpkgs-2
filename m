From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unbound: optionally support DNS-over-HTTPS
Date: Sat, 13 Feb 2021 21:08:41 +0000
Message-ID: <108151.c778678544@nixpkgs.nixlore.dev>
In-Reply-To: <108151@nixpkgs.nixlore.dev>
References: <108151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108151#issuecomment-778678544
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The introduced `withDoH` argument default to `false`, meaning that the feature itself would not be built without overriding the package.

The test in `nixos/test/unbound.nix` tests the default package ( which makes sense to me). Do you want to switch `withDoH` to `true by default or would you rather override the package in the testsuite ?
