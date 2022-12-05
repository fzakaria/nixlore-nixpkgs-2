From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rustPlatform.buildRustPackage: build auditable binaries
Date: Mon, 05 Dec 2022 22:27:00 +0000
Message-ID: <204686.c1338266527@nixpkgs.nixlore.dev>
In-Reply-To: <204686@nixpkgs.nixlore.dev>
References: <204686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204686#issuecomment-1338266527
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the changes to the hook will cause every package to be rebuilt anyway I don't think there's necessarily much harm in enabling it by default now, but I'm also not familiar enough with the Rust ecosystem to know whether or not just doing this is likely to be harmful in some edgecase.
