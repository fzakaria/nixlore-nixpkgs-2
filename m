From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 10:50:36 +0000
Message-ID: <167016.c1087403291@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1087403291
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point most important is to fix eval. Basically, it means updating all expressions to use `cudaPackages`.

After that, I will break `cuda-packages.nix` into several extensions (files containing `final: prev: {}`). The main set, then extensions for cudatoolkit, cudatoolkit-redist, cudnn, cutensor.
