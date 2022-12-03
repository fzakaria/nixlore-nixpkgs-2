From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.rapidfuzz: 2.13.2 -> 2.13.3 and fix darwin build
Date: Sat, 03 Dec 2022 23:24:00 +0000
Message-ID: <204153.c1336277408@nixpkgs.nixlore.dev>
In-Reply-To: <204153@nixpkgs.nixlore.dev>
References: <204153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204153#issuecomment-1336277408
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly,

@ofborg build python310Packages.levenshtein

Still doesn't build for me on macos 10.15 (or at least the resulting module won't import)
