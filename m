From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.10.6 -> 2.0.1
Date: Mon, 25 Sep 2023 06:48:37 +0000
Message-ID: <256997.c1733022691@nixpkgs.nixlore.dev>
In-Reply-To: <256997@nixpkgs.nixlore.dev>
References: <256997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256997#issuecomment-1733022691
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package already uses `buildNpmPackage`, and from my tests the upstream `package-lock.json` causes build failures with `buildPhase` trying to fetch `lerna`.

Oops that's what I meant. Do we at least have an issue tracking that?
