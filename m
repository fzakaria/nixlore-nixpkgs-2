From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Thu, 29 Sep 2022 11:58:20 +0000
Message-ID: <189028.c1262174902@nixpkgs.nixlore.dev>
In-Reply-To: <189028@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#issuecomment-1262174902
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can the `libnvidia-ml.so.1` hard linking as `/run/opengl-driver/lib/libnvidia-ml.so.1` pose some problems on non-NixOs systems ?

Yes, this Nix package with that patch will only be usable on NixOS.
