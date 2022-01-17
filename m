From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Mon, 17 Jan 2022 02:31:18 +0000
Message-ID: <155290.c1014083251@nixpkgs.nixlore.dev>
In-Reply-To: <155290@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#issuecomment-1014083251
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests are failing on aarch64, looks like they're sensitive to timing and run too slowly.

Going to turn those off, don't want high load on a build system making tests flaky.
