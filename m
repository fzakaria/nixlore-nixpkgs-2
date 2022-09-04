From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nspawn containers: doc recommends option (wantedBy) that doesn't work
Date: Sun, 04 Sep 2022 09:09:54 +0000
Message-ID: <189499.c1236294388@nixpkgs.nixlore.dev>
In-Reply-To: <189499@nixpkgs.nixlore.dev>
References: <189499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189499#issuecomment-1236294388
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, wantedBy is not a valid option for nspawn files. It was introduced with following commit by adding `sharedOptions`:
https://github.com/NixOS/nixpkgs/commit/522c16bd8669dd2d71fd4c01b2b2fe02a0a7a02c
