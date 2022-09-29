From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Thu, 29 Sep 2022 14:23:03 +0000
Message-ID: <189028.c1262358873@nixpkgs.nixlore.dev>
In-Reply-To: <189028@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#issuecomment-1262358873
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would, maybe, define this patch in Nix (via `writeText`?), and use the `addOpenGLRunpath.driverLink` value instead of `/run/opengl-driver/...` because there's an intent to rename the "opengl-driver" eventually.
> 
> Maybe it would be even simpler to substitute `/run/opengl-driver/lib` with `driverLink` after the patch phase (the substitute would require a comment explaining that it's there in case of a rename, and the CDLL line in the diff would require a comment that this gets substituted later)

I am not sure how to properly do this...
Do I need to create a separate `libnvidia-path.patch` file and reference it in the derivation ?
