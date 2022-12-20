From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Tue, 20 Dec 2022 23:26:11 +0000
Message-ID: <204125.c1360460539@nixpkgs.nixlore.dev>
In-Reply-To: <204125@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#issuecomment-1360460539
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cidkidnix that shouldn't be necessary for a 32-bit build; nixpkgs' cross-compilation package set "splicing" mechanism should be feeding in dependencies from the appropriate package set. It works fine for me just altering mesa's `callPackage` args to take LLVM 15 & disable OpenCL in `pkgs/top-level/all-packages.nix`.
