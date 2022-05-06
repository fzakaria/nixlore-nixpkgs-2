From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: {citra,duckstation}: Cubeb audio backend doesn't work on SDL interface
Date: Fri, 06 May 2022 20:42:25 +0000
Message-ID: <171173.c1119994313@nixpkgs.nixlore.dev>
In-Reply-To: <171173@nixpkgs.nixlore.dev>
References: <171173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171173#issuecomment-1119994313
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave a look at Firefox's derivation, and Cubeb isn't in `LD_LIBRARY_PATH`.
Cubeb is vendored in all of these applications (Citra, Duckstation, Dolphin and Firefox) and I guess statically linked too, so I doubt that's the problem.
