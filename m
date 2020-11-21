From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add support for parallel build
Date: Sat, 21 Nov 2020 01:03:30 +0000
Message-ID: <95622.c731480475@nixpkgs.nixlore.dev>
In-Reply-To: <95622@nixpkgs.nixlore.dev>
References: <95622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95622#issuecomment-731480475
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build --cores 2 -A ...` should set the `NIX_BUILD_CORES` within a build
