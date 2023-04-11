From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Tue, 11 Apr 2023 21:40:14 +0000
Message-ID: <224927.c1504128732@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1504128732
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cudaPackages.nvidia_driver`, `truecrack` are marked as broken, so that explains that failure. `mathematica-cuda` doesn't build without downloading something into nix store manually, so that one always fails nixpkgs-review. I'm attempting to build the remaining failures from https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1500902143 now.
