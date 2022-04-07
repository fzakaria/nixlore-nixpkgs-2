From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: set enableParallelBuilding = true
Date: Thu, 07 Apr 2022 13:02:10 +0000
Message-ID: <167690.c1091708530@nixpkgs.nixlore.dev>
In-Reply-To: <167690@nixpkgs.nixlore.dev>
References: <167690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167690#issuecomment-1091708530
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Walltime for single-core compilation is a bit over 8 minutes on my laptop, and the build parallelizes well. It's not a huge amount in absolute terms, but that very often adds ~10 minutes to my waiting time when testing Sage on ofBorg aarch64.
