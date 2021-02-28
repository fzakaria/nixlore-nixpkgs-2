From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoBuildHook: do not use when buildPhase is set
Date: Sun, 28 Feb 2021 17:03:50 +0000
Message-ID: <114669.c787484257@nixpkgs.nixlore.dev>
In-Reply-To: <114669@nixpkgs.nixlore.dev>
References: <114669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114669#issuecomment-787484257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be appropriate to land this on master instead of staging, since it fixes a channel blocker? There are 9 packages that use `buildRustPackage` and do `buildPhase = null;` in nixpkgs.

No, because then everyone would need to rebuild all rust and python packages for the next half day or day.
