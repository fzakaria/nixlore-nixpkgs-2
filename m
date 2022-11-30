From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 0.9.5 -> 0.9.6
Date: Wed, 30 Nov 2022 20:22:21 +0000
Message-ID: <121712.c1332695364@nixpkgs.nixlore.dev>
In-Reply-To: <121712@nixpkgs.nixlore.dev>
References: <121712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121712#issuecomment-1332695364
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean like this right?

```nix
//.. top-level/all-packages.nix
 mill = callPackage ../development/tools/build-managers/mill {};
```

It started to build jdk 19 from source when building the package for some reason, (does that also for sbt, so I guess its ok:). I'll open a PR when it's finished building and if everything works out well.
