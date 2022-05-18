From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: compile from source
Date: Wed, 18 May 2022 15:13:52 +0000
Message-ID: <172928.c1130147015@nixpkgs.nixlore.dev>
In-Reply-To: <172928@nixpkgs.nixlore.dev>
References: <172928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172928#issuecomment-1130147015
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting IFD when I was trying to get it from `src`. See commit: https://github.com/NixOS/nixpkgs/commit/fba059052a7bd2c4da88075bd39e03a49d6a10d1 and corresponding ofborg output: https://gist.github.com/GrahamcOfBorg/127a72ced21ffef0e4212d48d124e32b

Using the `mkYarnPackage` would require me to put the actual build in `postBuild` because `myYarnPackage` does all of the things that I'm doing in the `configurePhase` in the `buildPhase`, and I don't think that's ideal.
