From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Mon, 04 Dec 2023 15:50:46 +0000
Message-ID: <256324.c1838931050@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1838931050
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[cudaPackages.nccl: support building with CUDA < 11.4 with cudatoolkit](https://github.com/NixOS/nixpkgs/pull/256324/commits/253d9ad0687ae1b31b87059d561e1bb92a4a95ac)
[cudaPackages.nccl-tests: support building with CUDA < 11.4 with cudat…](https://github.com/NixOS/nixpkgs/pull/256324/commits/76a4375c9f62cb286d3a89aeebe1b947dbadf749)
[cudaPackages.saxpy: only available from CUDA 11.4 and on](https://github.com/NixOS/nixpkgs/pull/256324/commits/3e7b114a4cee028adf85eb954c9f62605cac33d2)
[python3Packages.tensorflow: move asserts to broken to avoid breaking …](https://github.com/NixOS/nixpkgs/pull/256324/commits/210519563be1eeb88a0174978e1f572db5c31414)
[python3Packages.jaxlib-bin: move asserts to broken to avoid breaking …](https://github.com/NixOS/nixpkgs/pull/256324/commits/ccd20550095bac8ff6ab10156dc95507547dbb85)
[ctranslate2: enable cuDNN only if it is available](https://github.com/NixOS/nixpkgs/pull/256324/commits/e4f2fe165a3dc7321f8660011c8d3ca1395a9e62)
[python3Packages.torch: enable cuDNN & NCCL only if available](https://github.com/NixOS/nixpkgs/pull/256324/commits/5058fd586136d953e11c1bcf887c56a3fb40c502)
[python3Packages.tensorflow: restore let-in expression to prevent infi…](https://github.com/NixOS/nixpkgs/pull/256324/commits/1ad7d5c947bd5fc308398b32051625064d064475)

Can go into a separate fast-track PR with the backport label
