From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: 5.2.1 -> 5.3.0
Date: Sat, 07 May 2022 17:30:42 +0000
Message-ID: <171859.c1120246450@nixpkgs.nixlore.dev>
In-Reply-To: <171859@nixpkgs.nixlore.dev>
References: <171859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171859#issuecomment-1120246450
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the hash mismatch @r-burns found. I was trying to run nixpkgs-review but I stopped it when it was going to build Tensorflow.

A common cause of such hash mismatches on Darwin is the case-insensitivity of HFS+. Does the jemalloc source have any directories with identically named files, modulo case?
