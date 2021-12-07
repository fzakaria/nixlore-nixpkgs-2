From: "dwagenk" <dwagenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13.compiler-rt: fix aarch32 patch
Date: Tue, 07 Dec 2021 19:51:07 +0000
Message-ID: <148602.c988219820@nixpkgs.nixlore.dev>
In-Reply-To: <148602@nixpkgs.nixlore.dev>
References: <148602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148602#issuecomment-988219820
X-GitHub-Login: dwagenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solved problems I had when cross compiling a nixos config for `armv7l-hf-multiplatform`.

Build runs through, I haven't tested anything on hardware though.
