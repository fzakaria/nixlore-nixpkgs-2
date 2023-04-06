From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages_12.cudatoolkit: hotfix after switching to autoPatchelfHook
Date: Thu, 06 Apr 2023 13:35:53 +0000
Message-ID: <224986.c1499075820@nixpkgs.nixlore.dev>
In-Reply-To: <224986@nixpkgs.nixlore.dev>
References: <224986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224986#issuecomment-1499075820
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I broke both `cudaPackages_11_8` and `cudaPackages_12`, should we consider `recurseIntoAttrs` for minor releases of `cudaPackages`? This would add a lot of noise to `nix search`, but IIUC would force `nixpkgs-review` to build all these flavours of cuda
