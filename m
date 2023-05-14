From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: patch to force single-threaded mode if reproducibility is desired
Date: Sun, 14 May 2023 10:33:31 +0000
Message-ID: <231768.c1546866329@nixpkgs.nixlore.dev>
In-Reply-To: <231768@nixpkgs.nixlore.dev>
References: <231768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231768#issuecomment-1546866329
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great find! Does this slow down the kernel build or is the parallelism inconsequential here?

This is more a developer comfort thing imo -- from the commit message in https://github.com/acmel/dwarves/commit/f104790698ae93f960ad80681984fbefa0292b6d it should be something like 20s -> 5s
