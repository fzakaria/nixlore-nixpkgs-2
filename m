From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: fix build on darwin
Date: Sun, 04 Dec 2022 00:31:43 +0000
Message-ID: <204003.c1336287194@nixpkgs.nixlore.dev>
In-Reply-To: <204003@nixpkgs.nixlore.dev>
References: <204003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204003#issuecomment-1336287194
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect you might need to add `platforms = lib.platforms.unix` for hydra to pick it up as a candidate to build with macos.
