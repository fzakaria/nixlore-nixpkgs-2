From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 3.1.11 -> 3.4.3
Date: Mon, 03 Jan 2022 09:50:07 +0000
Message-ID: <152702.c1003976226@nixpkgs.nixlore.dev>
In-Reply-To: <152702@nixpkgs.nixlore.dev>
References: <152702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152702#issuecomment-1003976226
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default cc of aarch64 is gcc9 (x86_64 on is gcc10), which caused the ICE.
I switch to gcc10Stdenv and compile it in arm64 Drone CI, it seems the error disappeared.

The commit: https://github.com/VergeDX/nixpkgs/commit/687d6cc5da37725834991c268ea2d7523140d401#diff-a45a9e94415ea5231fbac619e3eca6614b75e730f93f5986c163fc9304242517R69
The CI log: https://cloud.drone.io/VergeDX/actions-nix/9/1/2
