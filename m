From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.coreutils-musl: change pname to not break `nix-env`
Date: Wed, 11 Oct 2023 06:04:43 +0000
Message-ID: <259934.c1756861374@nixpkgs.nixlore.dev>
In-Reply-To: <259934@nixpkgs.nixlore.dev>
References: <259934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259934#issuecomment-1756861374
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilytrau @06kellyjac Here is a little concern. When a user search `coreutils` via nix-env, `coreutils-musl` may pop out, and users probably don't know what this variant is used for. In fact, I guess many users have installed `coreutils-9.4` under minimal-bootstrap because it's the latest.

So prefix with bootstrap-
