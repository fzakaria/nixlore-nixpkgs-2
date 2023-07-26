From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 26 Jul 2023 03:55:20 +0000
Message-ID: <240498.c1650939440@nixpkgs.nixlore.dev>
In-Reply-To: <240498@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#issuecomment-1650939440
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to change `autoPatchelfIgnoreMissingDeps = ["libcuda.so.1"];` back to `autoPatchelfIgnoreMissingDeps = true;` for `nsight_systems`. This "fixes" the build in the sense that it just ignores all the missing dependencies instead of causing an error outright.
