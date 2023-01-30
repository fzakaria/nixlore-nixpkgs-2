From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iosevka: use buildNpmPackage
Date: Mon, 30 Jan 2023 08:11:17 +0000
Message-ID: <213481.c1408157006@nixpkgs.nixlore.dev>
In-Reply-To: <213481@nixpkgs.nixlore.dev>
References: <213481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213481#issuecomment-1408157006
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit changes at least 3 different things:
- the packaging (to use `buildNpmPackage`)
- the formatting
- the version number

Splitting these different changes into atomic commits would be beneficial for the review today but also for archeology later on (e.g., if we realize using `buildNpmPackage` was a bad idea but the version bump was a good one).
